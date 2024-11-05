From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ats2: move to by-name
Date: Tue, 05 Nov 2024 01:56:12 +0000
Message-ID: <353745.patch.6bd632f1646c@nixpkgs.nixlore.dev>
In-Reply-To: <353745@nixpkgs.nixlore.dev>
References: <353745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353745/commits/6bd632f1646c3ee798e2e09c9fc3ad265436e3f8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/ats2/package.nix              | 76 +++++++++++++++++++
 pkgs/by-name/at/ats2/setup-contrib-hook.sh    |  1 +
 pkgs/by-name/at/ats2/setup-hook.sh            |  1 +
 pkgs/development/compilers/ats2/default.nix   | 76 -------------------
 .../compilers/ats2/setup-contrib-hook.sh      |  1 -
 pkgs/development/compilers/ats2/setup-hook.sh |  1 -
 pkgs/top-level/all-packages.nix               |  1 -
 7 files changed, 78 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/at/ats2/package.nix
 create mode 100644 pkgs/by-name/at/ats2/setup-contrib-hook.sh
 create mode 100644 pkgs/by-name/at/ats2/setup-hook.sh
 delete mode 100644 pkgs/development/compilers/ats2/default.nix
 delete mode 100644 pkgs/development/compilers/ats2/setup-contrib-hook.sh
 delete mode 100644 pkgs/development/compilers/ats2/setup-hook.sh

diff --git a/pkgs/by-name/at/ats2/package.nix b/pkgs/by-name/at/ats2/package.nix
new file mode 100644
index 000000000000..339d9e6b7e31
--- /dev/null
+++ b/pkgs/by-name/at/ats2/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gmp,
+  withEmacsSupport ? true,
+  withContrib ? true,
+}:
+
+let
+  versionPkg = "0.4.2";
+
+  contrib = fetchurl {
+    url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-contrib-${versionPkg}.tgz";
+    hash = "sha256-m0hfBLsaNiLaIktcioK+ZtWUsWht3IDSJ6CzgJmS06c=";
+  };
+
+  postInstallContrib = lib.optionalString withContrib ''
+    local contribDir=$out/lib/ats2-postiats-*/ ;
+    mkdir -p $contribDir ;
+    tar -xzf "${contrib}" --strip-components 1 -C $contribDir ;
+  '';
+
+  postInstallEmacs = lib.optionalString withEmacsSupport ''
+    local siteLispDir=$out/share/emacs/site-lisp/ats2 ;
+    mkdir -p $siteLispDir ;
+    install -m 0644 -v ./utils/emacs/*.el $siteLispDir ;
+  '';
+in
+
+stdenv.mkDerivation rec {
+  pname = "ats2";
+  version = versionPkg;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-gmp-${version}.tgz";
+    hash = "sha256-UWgDjFojPBYgykrCrJyYvVWY+Gc5d4aRGjTWjc528AM=";
+  };
+
+  postPatch = lib.optionalString stdenv.cc.isClang ''
+    sed -i 's/gcc/clang/g' utils/*/DATS/atscc_util.dats
+  '';
+
+  buildInputs = [ gmp ];
+
+  # Disable parallel build, errors:
+  #  *** No rule to make target 'patscc.dats', needed by 'patscc_dats.c'.  Stop.
+  enableParallelBuilding = false;
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CCOMP=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
+
+  setupHook =
+    let
+      hookFiles = [ ./setup-hook.sh ] ++ lib.optional withContrib ./setup-contrib-hook.sh;
+    in
+    builtins.toFile "setupHook.sh" (lib.concatMapStringsSep "\n" builtins.readFile hookFiles);
+
+  postInstall = postInstallContrib + postInstallEmacs;
+
+  meta = with lib; {
+    description = "Functional programming language with dependent types";
+    homepage = "http://www.ats-lang.org";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      thoughtpolice
+      ttuegel
+      bbarker
+    ];
+  };
+}
diff --git a/pkgs/by-name/at/ats2/setup-contrib-hook.sh b/pkgs/by-name/at/ats2/setup-contrib-hook.sh
new file mode 100644
index 000000000000..8c5e123b61c4
--- /dev/null
+++ b/pkgs/by-name/at/ats2/setup-contrib-hook.sh
@@ -0,0 +1 @@
+export PATSHOMERELOC=@out@/lib/ats2-postiats-@version@
diff --git a/pkgs/by-name/at/ats2/setup-hook.sh b/pkgs/by-name/at/ats2/setup-hook.sh
new file mode 100644
index 000000000000..67647b1edf69
--- /dev/null
+++ b/pkgs/by-name/at/ats2/setup-hook.sh
@@ -0,0 +1 @@
+export PATSHOME=@out@/lib/ats2-postiats-@version@
diff --git a/pkgs/development/compilers/ats2/default.nix b/pkgs/development/compilers/ats2/default.nix
deleted file mode 100644
index 339d9e6b7e31..000000000000
--- a/pkgs/development/compilers/ats2/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gmp,
-  withEmacsSupport ? true,
-  withContrib ? true,
-}:
-
-let
-  versionPkg = "0.4.2";
-
-  contrib = fetchurl {
-    url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-contrib-${versionPkg}.tgz";
-    hash = "sha256-m0hfBLsaNiLaIktcioK+ZtWUsWht3IDSJ6CzgJmS06c=";
-  };
-
-  postInstallContrib = lib.optionalString withContrib ''
-    local contribDir=$out/lib/ats2-postiats-*/ ;
-    mkdir -p $contribDir ;
-    tar -xzf "${contrib}" --strip-components 1 -C $contribDir ;
-  '';
-
-  postInstallEmacs = lib.optionalString withEmacsSupport ''
-    local siteLispDir=$out/share/emacs/site-lisp/ats2 ;
-    mkdir -p $siteLispDir ;
-    install -m 0644 -v ./utils/emacs/*.el $siteLispDir ;
-  '';
-in
-
-stdenv.mkDerivation rec {
-  pname = "ats2";
-  version = versionPkg;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-gmp-${version}.tgz";
-    hash = "sha256-UWgDjFojPBYgykrCrJyYvVWY+Gc5d4aRGjTWjc528AM=";
-  };
-
-  postPatch = lib.optionalString stdenv.cc.isClang ''
-    sed -i 's/gcc/clang/g' utils/*/DATS/atscc_util.dats
-  '';
-
-  buildInputs = [ gmp ];
-
-  # Disable parallel build, errors:
-  #  *** No rule to make target 'patscc.dats', needed by 'patscc_dats.c'.  Stop.
-  enableParallelBuilding = false;
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "CCOMP=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
-
-  setupHook =
-    let
-      hookFiles = [ ./setup-hook.sh ] ++ lib.optional withContrib ./setup-contrib-hook.sh;
-    in
-    builtins.toFile "setupHook.sh" (lib.concatMapStringsSep "\n" builtins.readFile hookFiles);
-
-  postInstall = postInstallContrib + postInstallEmacs;
-
-  meta = with lib; {
-    description = "Functional programming language with dependent types";
-    homepage = "http://www.ats-lang.org";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      thoughtpolice
-      ttuegel
-      bbarker
-    ];
-  };
-}
diff --git a/pkgs/development/compilers/ats2/setup-contrib-hook.sh b/pkgs/development/compilers/ats2/setup-contrib-hook.sh
deleted file mode 100644
index 8c5e123b61c4..000000000000
--- a/pkgs/development/compilers/ats2/setup-contrib-hook.sh
+++ /dev/null
@@ -1 +0,0 @@
-export PATSHOMERELOC=@out@/lib/ats2-postiats-@version@
diff --git a/pkgs/development/compilers/ats2/setup-hook.sh b/pkgs/development/compilers/ats2/setup-hook.sh
deleted file mode 100644
index 67647b1edf69..000000000000
--- a/pkgs/development/compilers/ats2/setup-hook.sh
+++ /dev/null
@@ -1 +0,0 @@
-export PATSHOME=@out@/lib/ats2-postiats-@version@
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 324161235eb4..9b8e8f385fdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14180,7 +14180,6 @@ with pkgs;
   aspectj = callPackage ../development/compilers/aspectj { };
 
   ats = callPackage ../development/compilers/ats { };
-  ats2 = callPackage ../development/compilers/ats2 { };
 
   ats-acc = callPackage ../development/tools/ats-acc { };
 
