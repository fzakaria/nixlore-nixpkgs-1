From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lem: init at 2.2.0
Date: Thu, 22 May 2025 13:34:24 +0000
Message-ID: <409769.patch.2d62e54304c6@nixpkgs.nixlore.dev>
In-Reply-To: <409769@nixpkgs.nixlore.dev>
References: <409769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409769/commits/2d62e54304c6bc81503ee467489315dbd2f999e0
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../le/lem/cffi-libffi-darwin-ffi-h.patch     |  14 ++
 pkgs/by-name/le/lem/package.nix               | 174 ++++++++++++++++++
 pkgs/by-name/le/lem/setup-hook.sh             |  56 ++++++
 3 files changed, 244 insertions(+)
 create mode 100644 pkgs/by-name/le/lem/cffi-libffi-darwin-ffi-h.patch
 create mode 100644 pkgs/by-name/le/lem/package.nix
 create mode 100644 pkgs/by-name/le/lem/setup-hook.sh

diff --git a/pkgs/by-name/le/lem/cffi-libffi-darwin-ffi-h.patch b/pkgs/by-name/le/lem/cffi-libffi-darwin-ffi-h.patch
new file mode 100644
index 000000000000..15c4a4588755
--- /dev/null
+++ b/pkgs/by-name/le/lem/cffi-libffi-darwin-ffi-h.patch
@@ -0,0 +1,14 @@
+--- a/libffi/libffi-types.lisp
++++ b/libffi/libffi-types.lisp
+@@ -43,9 +43,6 @@
+ 
+ (pkg-config-cflags "libffi" :optional t)
+ 
+-#+darwin
+-(include "ffi/ffi.h")
+-#-darwin
+ (include "ffi.h")
+ 
+ (cenum status
+
+Diff finished.  Sun Nov 13 00:23:10 2022
\ No newline at end of file
diff --git a/pkgs/by-name/le/lem/package.nix b/pkgs/by-name/le/lem/package.nix
new file mode 100644
index 000000000000..d9bf39b66063
--- /dev/null
+++ b/pkgs/by-name/le/lem/package.nix
@@ -0,0 +1,174 @@
+{
+  lib,
+  sbcl,
+  autoconf,
+  automake,
+  libffi,
+  libtool,
+  openssl,
+  makeBinaryWrapper,
+  pkg-config,
+  stdenvNoCC,
+  stdenv,
+  which,
+  git,
+  cacert,
+  writeText,
+  fetchFromGitHub,
+}:
+let
+  lem = sbcl.buildASDFSystem rec {
+    pname = "lem";
+    version = "2.2.0";
+    systems = [ "lem-fake-interface" ];
+    src = fetchFromGitHub {
+      owner = "lem-project";
+      repo = "lem";
+      tag = "v${version}";
+      hash = "sha256-aMPyeOXyFSxhh75eiAwMStLc2fO1Dwi2lQsuH0IYMd0=";
+    };
+
+    meta = {
+      description = "Common Lisp editor/IDE with high extensibility";
+      homepage = "https://lem-project.github.io/";
+      mainProgram = "lem";
+      license = with lib.licenses; [ mit ];
+      maintainers = with lib.maintainers; [ justdeeevin ];
+      platforms = lib.platforms.unix;
+    };
+
+    nativeBuildInputs = [
+      autoconf
+      automake
+      libffi
+      libtool
+      makeBinaryWrapper
+      pkg-config
+    ];
+
+    nativeLibs = [
+      libffi
+      openssl
+    ];
+
+    qlBundleLibs = stdenvNoCC.mkDerivation {
+      pname = "${pname}-qlot-bundle";
+      inherit src version;
+
+      nativeBuildInputs = [
+        sbcl.pkgs.qlot-cli
+        which
+        git
+        cacert
+      ];
+
+      installPhase = ''
+        runHook preInstall
+
+        export HOME=$(mktemp -d)
+        qlot install --jobs $NIX_BUILD_CORES --no-deps --no-color
+        qlot bundle --no-color
+
+        # Unnecessary and also platform-dependent file
+        rm .bundle-libs/bundle-info.sexp
+
+        # Remove vendored .so files
+        find .bundle-libs \
+          -type f '(' -name '*.so' -o -name '*.dll' ')' -exec rm '{}' ';'
+
+        cp -r .bundle-libs $out
+
+        runHook postInstall
+      '';
+
+      dontBuild = true;
+      dontFixup = true;
+      outputHashMode = "recursive";
+      outputHash =
+        if stdenv.isDarwin then
+          "sha256-BV1m58fUe1zfLH5iKbDP7KTNhv1p+g3W99tFQFYxPqs="
+        else
+          "sha256-DDFUP/lEkxoCNil23KlSqJb0mWCriAgNzpq8RAF4mFc=";
+    };
+
+    configurePhase = ''
+      runHook preConfigure
+      mkdir -p $out/share/lem
+      pushd $out/share/lem
+        cp -r $qlBundleLibs .bundle-libs
+        chmod -R +w .bundle-libs
+
+        # build async-process native part
+        pushd .bundle-libs/software/async-process-*
+          chmod +x bootstrap
+          ./bootstrap
+        popd
+
+        # nixpkgs patch to fix cffi build on darwin
+        pushd .bundle-libs/software/cffi-*
+          patch -p1 <${./cffi-libffi-darwin-ffi-h.patch}
+        popd
+      popd
+
+      source ${./setup-hook.sh}
+      buildAsdfPath
+
+      runHook postConfigure
+    '';
+
+    buildScript = writeText "build-lem.lisp" ''
+      (defpackage :nix-cl-user
+        (:use :cl))
+
+      (in-package :nix-cl-user)
+      (load "${lem.asdfFasl}/asdf.${lem.faslExt}")
+
+      ;; Avoid writing to the global fasl cache
+      (asdf:initialize-output-translations
+        '(:output-translations :disable-cache
+                               :inherit-configuration))
+
+      (defvar *systems* (uiop:split-string (uiop:getenv "systems")))
+      (defvar *out-path* (uiop:getenv "out"))
+      (defvar *share-path* (concatenate 'string
+                            *out-path*
+                            "/share/lem"))
+      (defvar *bundle-path* (concatenate 'string
+                            *share-path*
+                            "/.bundle-libs/bundle.lisp"))
+
+      ;; Initial load
+      (let ((asdf:*system-definition-search-functions*
+               (copy-list asdf:*system-definition-search-functions*)))
+        (load *bundle-path*)
+        (loop :for system :in *systems*
+              :do (asdf:load-system system)))
+
+      ;; Load the bundle on every startup
+      (uiop:register-image-restore-hook
+        (lambda ()
+          (load *bundle-path*))
+           nil)
+
+      (setf uiop:*image-entry-point* #'lem:main)
+      (uiop:dump-image
+        "lem"
+        :executable t
+        :compression t)
+    '';
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin $out/share/lem
+      mv lem $out/bin
+      wrapProgram $out/bin/lem \
+        --prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH" \
+        --prefix DYLD_LIBRARY_PATH : "$DYLD_LIBRARY_PATH"
+
+      cp -r . $out/share/lem
+
+      runHook postInstall
+    '';
+  };
+in
+lem
diff --git a/pkgs/by-name/le/lem/setup-hook.sh b/pkgs/by-name/le/lem/setup-hook.sh
new file mode 100644
index 000000000000..6beb96231b21
--- /dev/null
+++ b/pkgs/by-name/le/lem/setup-hook.sh
@@ -0,0 +1,56 @@
+# This setup hook adds every propagated lisp system to CL_SOURCE_REGISTRY
+
+buildAsdfPath () {
+    declare -A seen=()
+    for dep in $propagatedBuildInputs; do
+        _addToAsdfPath $dep
+    done
+}
+
+addFileToSearchPathWithCustomDelimiter() {
+    local delimiter="$1"
+    local varName="$2"
+    local file="$3"
+    if [[ -f "$file" && "${!varName:+${delimiter}${!varName}${delimiter}}" \
+          != *"${delimiter}${file}${delimiter}"* ]]; then
+        export "${varName}=${!varName:+${!varName}${delimiter}}${file}"
+    fi
+}
+
+addFileToSearchPath() {
+    addFileToSearchPathWithCustomDelimiter ":" "$@"
+}
+
+_addToAsdfPath ()  {
+    local dep="$1"
+    if [ -v seen[$dep] ]; then
+        return
+    else
+        seen[$dep]=1
+        local path="$dep"
+
+        # FIXME slow
+
+        while read file; do
+            case "${file##*.}" in
+                jar) addFileToSearchPath "CLASSPATH" "$file" ;;
+                class) addToSearchPath "CLASSPATH" "${file%/*}" ;;
+                so) addToSearchPath "LD_LIBRARY_PATH" "${file%/*}" ;;
+                dylib) addToSearchPath "DYLD_LIBRARY_PATH" "${file%/*}" ;;
+                asd) addToSearchPath "CL_SOURCE_REGISTRY" "$path//" ;;
+            esac
+        done < <(find "$path" -type f,l -name '*.asd' -o -name '*.jar' \
+                      -o -name '*.class' -o -name '*.so' -o -name '*.dylib')
+
+        local prop="$dep/nix-support/propagated-build-inputs"
+
+        if [ -e "$prop" ]; then
+            local new_system
+            for new_system in $(cat $prop); do
+                _addToAsdfPath "$new_system"
+            done
+        fi
+    fi
+}
+
+# addEnvHooks "$targetOffset" buildAsdfPath
