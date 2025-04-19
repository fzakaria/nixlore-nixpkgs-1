From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myEnvFun: move to by-name
Date: Sat, 19 Apr 2025 00:35:57 +0000
Message-ID: <399900.patch.addacfce6873@nixpkgs.nixlore.dev>
In-Reply-To: <399900@nixpkgs.nixlore.dev>
References: <399900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399900/commits/addacfce6873a20a49fe32d83f0318cdb6356214
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myEnvFun/loadenv.sh  |  22 ++++
 pkgs/by-name/my/myEnvFun/package.nix | 162 ++++++++++++++++++++++++++
 pkgs/misc/my-env/default.nix         | 163 ---------------------------
 pkgs/misc/my-env/loadenv.sh          |  22 ----
 pkgs/top-level/all-packages.nix      |   4 -
 5 files changed, 184 insertions(+), 189 deletions(-)
 create mode 100644 pkgs/by-name/my/myEnvFun/loadenv.sh
 create mode 100644 pkgs/by-name/my/myEnvFun/package.nix
 delete mode 100644 pkgs/misc/my-env/default.nix
 delete mode 100644 pkgs/misc/my-env/loadenv.sh

diff --git a/pkgs/by-name/my/myEnvFun/loadenv.sh b/pkgs/by-name/my/myEnvFun/loadenv.sh
new file mode 100644
index 000000000000..1688d2f158fb
--- /dev/null
+++ b/pkgs/by-name/my/myEnvFun/loadenv.sh
@@ -0,0 +1,22 @@
+#!@shell@
+
+OLDPATH="$PATH"
+OLDTZ="$TZ"
+OLD_http_proxy="$http_proxy"
+OLD_ftp_proxy="$http_proxy"
+source @myenvpath@
+
+PATH="$PATH:$OLDPATH"
+export PS1="\n@name@:[\u@\h:\w]\$ "
+export NIX_MYENV_NAME="@name@"
+export buildInputs
+export TZ="$OLDTZ"
+export http_proxy="$OLD_http_proxy"
+export ftp_proxy="$OLD_ftp_proxy"
+
+if test $# -gt 0; then
+    exec "$@"
+else
+    exec @shell@
+fi
+
diff --git a/pkgs/by-name/my/myEnvFun/package.nix b/pkgs/by-name/my/myEnvFun/package.nix
new file mode 100644
index 000000000000..d65083afe3e6
--- /dev/null
+++ b/pkgs/by-name/my/myEnvFun/package.nix
@@ -0,0 +1,162 @@
+# idea: provide a build environments for your development of preference
+/*
+  #### examples of use: ####
+  # Add this to your ~/.config/nixpkgs/config.nix:
+  {
+    packageOverrides = pkgs : with pkgs; {
+      sdlEnv = pkgs.myEnvFun {
+          name = "sdl";
+          nativeBuildInputs = [ cmake pkg-config ];
+          buildInputs = [ stdenv SDL SDL_image SDL_ttf SDL_gfx SDL_net];
+      };
+    };
+  }
+
+  # Then you can install it by:
+  #  $ nix-env -i env-sdl
+  # And you can load it simply calling:
+  #  $ load-env-sdl
+  # and this will update your env vars to have 'make' and 'gcc' finding the SDL
+  # headers and libs.
+
+  ##### Another example, more complicated but achieving more: #######
+  # Make an environment to build nix from source and create ctags (tagfiles can
+  # be extracted from TAG_FILES) from every source package. Here would be a
+  # full ~/.config/nixpkgs/config.nix
+  {
+    packageOverrides = pkgs : with pkgs; with sourceAndTags;
+    let complicatedMyEnv = { name, buildInputs ? [], cTags ? [], extraCmds ? ""}:
+            pkgs.myEnvFun {
+              inherit name;
+            buildInputs = buildInputs
+                  ++ map (x : sourceWithTagsDerivation
+                    ( (addCTaggingInfo x ).passthru.sourceWithTags ) ) cTags;
+            extraCmds = ''
+              ${extraCmds}
+              HOME=${builtins.getEnv "HOME"}
+              . ~/.bashrc
+            '';
+          };
+    in rec {
+      # this is the example we will be using
+      nixEnv = complicatedMyEnv {
+        name = "nix";
+        buildInputs = [ libtool stdenv perl curl bzip2 openssl db5 autoconf automake zlib ];
+      };
+    };
+  }
+
+  # Now we should build our newly defined custom environment using this command on a shell, so type:
+  #  $ nix-env -i env-nix
+
+  # You can load the environment simply typing a "load-env-${name}" command.
+  #  $ load-env-nix
+  # The result using that command should be:
+  #  env-nix loaded
+  and show you a shell with a prefixed prompt.
+*/
+
+{
+  stdenv,
+  replaceVars,
+  pkgs,
+}:
+let
+  inherit (stdenv) mkDerivation;
+in
+{
+  stdenv ? pkgs.stdenv,
+  name,
+  buildInputs ? [ ],
+  propagatedBuildInputs ? [ ],
+  extraCmds ? "",
+  cleanupCmds ? "",
+  shell ? "${pkgs.bashInteractive}/bin/bash --norc",
+}:
+
+mkDerivation {
+  inherit buildInputs propagatedBuildInputs;
+
+  name = "env-${name}";
+  phases = [
+    "buildPhase"
+    "fixupPhase"
+  ];
+  setupNew = stdenv.setupScript;
+
+  buildPhase = ''
+    set -x
+    mkdir -p "$out/dev-envs" "$out/nix-support" "$out/bin"
+    s="$out/nix-support/setup-new-modified"
+    # shut some warning up.., do not use set -e
+    sed -e 's@set -eu@@' \
+        -e 's@assertEnvExists\s\+NIX_STORE@:@' \
+        -e 's@trap.*@@' \
+        -e '1i initialPath="${toString stdenv.initialPath}"' \
+        "$setupNew" > "$s"
+    cat >> "$out/dev-envs/''${name/env-/}" << EOF
+      defaultNativeBuildInputs="$defaultNativeBuildInputs"
+      buildInputs="$buildInputs"
+      propagatedBuildInputs="$propagatedBuildInputs"
+      # the setup-new script wants to write some data to a temp file.. so just let it do that and tidy up afterwards
+      tmp="\$("${pkgs.coreutils}/bin/mktemp" -d)"
+      NIX_BUILD_TOP="\$tmp"
+      phases=
+      # only do all the setup stuff in nix-support/*
+      set +e
+      # This prevents having -rpath /lib in NIX_LDFLAGS
+      export NIX_NO_SELF_RPATH=1
+      if [[ -z "\$ZSH_VERSION" ]]; then
+        source "$s"
+      else
+        setopt interactivecomments
+        # fix bash indirection
+        # let's hope the bash arrays aren't used
+        # substitute is using bash array, so skip it
+        echo '
+            setopt NO_BAD_PATTERN
+            setopt NO_BANG_HIST
+            setopt NO_BG_NICE
+            setopt NO_EQUALS
+            setopt NO_FUNCTION_ARGZERO
+            setopt GLOB_SUBST
+            setopt NO_HUP
+            setopt INTERACTIVE_COMMENTS
+            setopt KSH_ARRAYS
+            setopt NO_MULTIOS
+            setopt NO_NOMATCH
+            setopt RM_STAR_SILENT
+            setopt POSIX_BUILTINS
+            setopt SH_FILE_EXPANSION
+            setopt SH_GLOB
+            setopt SH_OPTION_LETTERS
+            setopt SH_WORD_SPLIT
+          ' >> "\$tmp/script"
+        sed -e 's/\''${!\([^}]*\)}/\''${(P)\1}/g' \
+            -e 's/[[]\*\]//' \
+            -e 's/substitute() {/ substitute() { return; /' \
+            -e 's@PATH=\$@PATH=${pkgs.coreutils}/bin@' \
+            "$s" >> "\$tmp/script"
+        echo "\$tmp/script";
+        source "\$tmp/script";
+      fi
+      ${pkgs.coreutils}/bin/rm -fr "\$tmp"
+      ${extraCmds}
+
+      nix_cleanup() {
+        :
+        ${cleanupCmds}
+      }
+
+      export PATH
+      echo $name loaded >&2
+
+      trap nix_cleanup EXIT
+    EOF
+
+    mkdir -p $out/bin
+    sed -e 's,@shell@,${shell},' -e s,@myenvpath@,$out/dev-envs/${name}, \
+      -e 's,@name@,${name},' ${./loadenv.sh} > $out/bin/load-env-${name}
+    chmod +x $out/bin/load-env-${name}
+  '';
+}
diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
deleted file mode 100644
index f4a556a8b548..000000000000
--- a/pkgs/misc/my-env/default.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-# idea: provide a build environments for your development of preference
-/*
-  #### examples of use: ####
-  # Add this to your ~/.config/nixpkgs/config.nix:
-  {
-    packageOverrides = pkgs : with pkgs; {
-      sdlEnv = pkgs.myEnvFun {
-          name = "sdl";
-          nativeBuildInputs = [ cmake pkg-config ];
-          buildInputs = [ stdenv SDL SDL_image SDL_ttf SDL_gfx SDL_net];
-      };
-    };
-  }
-
-  # Then you can install it by:
-  #  $ nix-env -i env-sdl
-  # And you can load it simply calling:
-  #  $ load-env-sdl
-  # and this will update your env vars to have 'make' and 'gcc' finding the SDL
-  # headers and libs.
-
-  ##### Another example, more complicated but achieving more: #######
-  # Make an environment to build nix from source and create ctags (tagfiles can
-  # be extracted from TAG_FILES) from every source package. Here would be a
-  # full ~/.config/nixpkgs/config.nix
-  {
-    packageOverrides = pkgs : with pkgs; with sourceAndTags;
-    let complicatedMyEnv = { name, buildInputs ? [], cTags ? [], extraCmds ? ""}:
-            pkgs.myEnvFun {
-              inherit name;
-            buildInputs = buildInputs
-                  ++ map (x : sourceWithTagsDerivation
-                    ( (addCTaggingInfo x ).passthru.sourceWithTags ) ) cTags;
-            extraCmds = ''
-              ${extraCmds}
-              HOME=${builtins.getEnv "HOME"}
-              . ~/.bashrc
-            '';
-          };
-    in rec {
-      # this is the example we will be using
-      nixEnv = complicatedMyEnv {
-        name = "nix";
-        buildInputs = [ libtool stdenv perl curl bzip2 openssl db5 autoconf automake zlib ];
-      };
-    };
-  }
-
-  # Now we should build our newly defined custom environment using this command on a shell, so type:
-  #  $ nix-env -i env-nix
-
-  # You can load the environment simply typing a "load-env-${name}" command.
-  #  $ load-env-nix
-  # The result using that command should be:
-  #  env-nix loaded
-  and show you a shell with a prefixed prompt.
-*/
-
-{
-  mkDerivation,
-  replaceVars,
-  pkgs,
-}:
-{
-  stdenv ? pkgs.stdenv,
-  name,
-  buildInputs ? [ ],
-  propagatedBuildInputs ? [ ],
-  extraCmds ? "",
-  cleanupCmds ? "",
-  shell ? "${pkgs.bashInteractive}/bin/bash --norc",
-}:
-
-mkDerivation {
-  inherit buildInputs propagatedBuildInputs;
-
-  name = "env-${name}";
-  phases = [
-    "buildPhase"
-    "fixupPhase"
-  ];
-  setupNew = ../../stdenv/generic/setup.sh;
-
-  buildPhase =
-    let
-      initialPath = import ../../stdenv/generic/common-path.nix { inherit pkgs; };
-    in
-    ''
-      set -x
-      mkdir -p "$out/dev-envs" "$out/nix-support" "$out/bin"
-      s="$out/nix-support/setup-new-modified"
-      # shut some warning up.., do not use set -e
-      sed -e 's@set -eu@@' \
-          -e 's@assertEnvExists\s\+NIX_STORE@:@' \
-          -e 's@trap.*@@' \
-          -e '1i initialPath="${toString initialPath}"' \
-          "$setupNew" > "$s"
-      cat >> "$out/dev-envs/''${name/env-/}" << EOF
-        defaultNativeBuildInputs="$defaultNativeBuildInputs"
-        buildInputs="$buildInputs"
-        propagatedBuildInputs="$propagatedBuildInputs"
-        # the setup-new script wants to write some data to a temp file.. so just let it do that and tidy up afterwards
-        tmp="\$("${pkgs.coreutils}/bin/mktemp" -d)"
-        NIX_BUILD_TOP="\$tmp"
-        phases=
-        # only do all the setup stuff in nix-support/*
-        set +e
-        # This prevents having -rpath /lib in NIX_LDFLAGS
-        export NIX_NO_SELF_RPATH=1
-        if [[ -z "\$ZSH_VERSION" ]]; then
-          source "$s"
-        else
-          setopt interactivecomments
-          # fix bash indirection
-          # let's hope the bash arrays aren't used
-          # substitute is using bash array, so skip it
-          echo '
-              setopt NO_BAD_PATTERN
-              setopt NO_BANG_HIST
-              setopt NO_BG_NICE
-              setopt NO_EQUALS
-              setopt NO_FUNCTION_ARGZERO
-              setopt GLOB_SUBST
-              setopt NO_HUP
-              setopt INTERACTIVE_COMMENTS
-              setopt KSH_ARRAYS
-              setopt NO_MULTIOS
-              setopt NO_NOMATCH
-              setopt RM_STAR_SILENT
-              setopt POSIX_BUILTINS
-              setopt SH_FILE_EXPANSION
-              setopt SH_GLOB
-              setopt SH_OPTION_LETTERS
-              setopt SH_WORD_SPLIT
-            ' >> "\$tmp/script"
-          sed -e 's/\''${!\([^}]*\)}/\''${(P)\1}/g' \
-              -e 's/[[]\*\]//' \
-              -e 's/substitute() {/ substitute() { return; /' \
-              -e 's@PATH=\$@PATH=${pkgs.coreutils}/bin@' \
-              "$s" >> "\$tmp/script"
-          echo "\$tmp/script";
-          source "\$tmp/script";
-        fi
-        ${pkgs.coreutils}/bin/rm -fr "\$tmp"
-        ${extraCmds}
-
-        nix_cleanup() {
-          :
-          ${cleanupCmds}
-        }
-
-        export PATH
-        echo $name loaded >&2
-
-        trap nix_cleanup EXIT
-      EOF
-
-      mkdir -p $out/bin
-      sed -e 's,@shell@,${shell},' -e s,@myenvpath@,$out/dev-envs/${name}, \
-        -e 's,@name@,${name},' ${./loadenv.sh} > $out/bin/load-env-${name}
-      chmod +x $out/bin/load-env-${name}
-    '';
-}
diff --git a/pkgs/misc/my-env/loadenv.sh b/pkgs/misc/my-env/loadenv.sh
deleted file mode 100644
index 1688d2f158fb..000000000000
--- a/pkgs/misc/my-env/loadenv.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-#!@shell@
-
-OLDPATH="$PATH"
-OLDTZ="$TZ"
-OLD_http_proxy="$http_proxy"
-OLD_ftp_proxy="$http_proxy"
-source @myenvpath@
-
-PATH="$PATH:$OLDPATH"
-export PS1="\n@name@:[\u@\h:\w]\$ "
-export NIX_MYENV_NAME="@name@"
-export buildInputs
-export TZ="$OLDTZ"
-export http_proxy="$OLD_http_proxy"
-export ftp_proxy="$OLD_ftp_proxy"
-
-if test $# -gt 0; then
-    exec "$@"
-else
-    exec @shell@
-fi
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b811f4842f5d..1958073212b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19234,10 +19234,6 @@ with pkgs;
 
   zap-chip-gui = zap-chip.override { withGui = true; };
 
-  myEnvFun = callPackage ../misc/my-env {
-    inherit (stdenv) mkDerivation;
-  };
-
   znc = callPackage ../applications/networking/znc { };
 
   zncModules = recurseIntoAttrs (callPackage ../applications/networking/znc/modules.nix { });
