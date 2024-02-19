From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scons-versions: merge all scons versions in a single file
Date: Mon, 19 Feb 2024 14:24:20 +0000
Message-ID: <289969.patch.08971a23fe60@nixpkgs.nixlore.dev>
In-Reply-To: <289969@nixpkgs.nixlore.dev>
References: <289969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289969/commits/08971a23fe60a640279a06f8b0bdf02be0aee9fc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the new by-name hierarchy conventions, it becomes harder to not follow
that. And, since I am still figuring out how to build Scons 4.6.0, it is better
to prepare the environment before.
---
 .../tools/build-managers/scons/3.1.2.nix      | 48 --------------
 .../tools/build-managers/scons/4.1.0.nix      | 57 ----------------
 .../tools/build-managers/scons/4.5.2.nix      | 62 ------------------
 .../tools/build-managers/scons/default.nix    | 65 +++++++++++++++++++
 .../tools/build-managers/scons/make-scons.nix | 48 ++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 ++-
 6 files changed, 120 insertions(+), 170 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/scons/3.1.2.nix
 delete mode 100644 pkgs/development/tools/build-managers/scons/4.1.0.nix
 delete mode 100644 pkgs/development/tools/build-managers/scons/4.5.2.nix
 create mode 100644 pkgs/development/tools/build-managers/scons/default.nix
 create mode 100644 pkgs/development/tools/build-managers/scons/make-scons.nix

diff --git a/pkgs/development/tools/build-managers/scons/3.1.2.nix b/pkgs/development/tools/build-managers/scons/3.1.2.nix
deleted file mode 100644
index 0bac0685b0d1..000000000000
--- a/pkgs/development/tools/build-managers/scons/3.1.2.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, fetchFromGitHub, python3 }:
-
-let
-  pname = "scons";
-  version = "3.1.2";
-  src = fetchFromGitHub {
-    owner = "Scons";
-    repo = "scons";
-    rev = version;
-    hash = "sha256-C3U4N7+9vplzoJoevQe5Zeuz0TDmB6/miMwBJLzA3WA=";
-  };
-in
-python3.pkgs.buildPythonApplication {
-  inherit pname version src;
-
-  outputs = [ "out" "man" ];
-
-  preConfigure = ''
-    python bootstrap.py
-    cd build/scons
-  '';
-
-  setupHook = ./setup-hook.sh;
-
-  doCheck = true;
-
-  passthru = {
-    # expose the used python version so tools using this (and extensing scos
-    # with other python modules) can use the exact same python version.
-    inherit python3;
-    python = python3;
-  };
-
-  meta = {
-    description = "An improved, cross-platform substitute for Make";
-    longDescription = ''
-      SCons is an Open Source software construction tool. Think of SCons as an
-      improved, cross-platform substitute for the classic Make utility with
-      integrated functionality similar to autoconf/automake and compiler caches
-      such as ccache. In short, SCons is an easier, more reliable and faster way
-      to build software.
-    '';
-    homepage = "https://scons.org/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
-# TODO: patch to get rid of distutils and other deprecations
diff --git a/pkgs/development/tools/build-managers/scons/4.1.0.nix b/pkgs/development/tools/build-managers/scons/4.1.0.nix
deleted file mode 100644
index f2edf5161aaf..000000000000
--- a/pkgs/development/tools/build-managers/scons/4.1.0.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib, fetchFromGitHub, python3 }:
-
-let
-  pname = "scons";
-  version = "4.1.0";
-  src = fetchFromGitHub {
-    owner = "Scons";
-    repo = "scons";
-    rev = version;
-    hash = "sha256-ldus/9ghqAMB7A+NrHiCQm7saCdIpqzufGCLxWRhYKU=";
-  };
-in
-python3.pkgs.buildPythonApplication {
-  inherit pname version src;
-
-  outputs = [ "out" "man" ];
-
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "build/dist" "dist"
-  '';
-
-  preConfigure = ''
-    python scripts/scons.py
-  '';
-
-  postInstall = ''
-    mkdir -pv "$man/share/man/man1"
-    mv -v "$out/"*.1 "$man/share/man/man1/"
-  '';
-
-  setupHook = ./setup-hook.sh;
-
-  # The release tarballs don't contain any tests (runtest.py and test/*):
-  doCheck = false;
-
-  passthru = {
-    # expose the used python version so tools using this (and extensing scos
-    # with other python modules) can use the exact same python version.
-    inherit python3;
-    python = python3;
-  };
-
-  meta = {
-    description = "An improved, cross-platform substitute for Make";
-    longDescription = ''
-      SCons is an Open Source software construction tool. Think of SCons as an
-      improved, cross-platform substitute for the classic Make utility with
-      integrated functionality similar to autoconf/automake and compiler caches
-      such as ccache. In short, SCons is an easier, more reliable and faster way
-      to build software.
-    '';
-    homepage = "https://scons.org/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/development/tools/build-managers/scons/4.5.2.nix b/pkgs/development/tools/build-managers/scons/4.5.2.nix
deleted file mode 100644
index f63702cb7ef4..000000000000
--- a/pkgs/development/tools/build-managers/scons/4.5.2.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib, fetchFromGitHub, python3 }:
-
-let
-  pname = "scons";
-  version = "4.5.2";
-  src = fetchFromGitHub {
-    owner = "Scons";
-    repo = "scons";
-    rev = version;
-    hash = "sha256-vxJsz24jDsPcttwPXq9+ztc/N7W4Gkydgykk/FLgZLo=";
-  };
-in
-python3.pkgs.buildPythonApplication {
-  inherit pname version src;
-
-  outputs = [ "out" "man" ];
-
-  patches = [
-    ./env.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "build/dist" "dist" \
-      --replace "build/doc/man/" ""
-  '';
-
-  preConfigure = ''
-    python scripts/scons.py
-  '';
-
-  postInstall = ''
-    mkdir -p "$man/share/man/man1"
-    mv "$out/"*.1 "$man/share/man/man1/"
-  '';
-
-  setupHook = ./setup-hook.sh;
-
-  # The release tarballs don't contain any tests (runtest.py and test/*):
-  doCheck = false;
-
-  passthru = {
-    # expose the used python version so tools using this (and extensing scos
-    # with other python modules) can use the exact same python version.
-    inherit python3;
-    python = python3;
-  };
-
-  meta = {
-    description = "An improved, cross-platform substitute for Make";
-    longDescription = ''
-      SCons is an Open Source software construction tool. Think of SCons as an
-      improved, cross-platform substitute for the classic Make utility with
-      integrated functionality similar to autoconf/automake and compiler caches
-      such as ccache. In short, SCons is an easier, more reliable and faster way
-      to build software.
-    '';
-    homepage = "https://scons.org/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/development/tools/build-managers/scons/default.nix b/pkgs/development/tools/build-managers/scons/default.nix
new file mode 100644
index 000000000000..52007e7fd688
--- /dev/null
+++ b/pkgs/development/tools/build-managers/scons/default.nix
@@ -0,0 +1,65 @@
+{ lib, fetchFromGitHub, python3 }:
+
+let
+  make-scons = (import ./make-scons.nix) {
+    inherit lib fetchFromGitHub python3;
+  };
+in
+{
+  scons_3_1_2 = make-scons {
+    version = "3.1.2";
+    hash = "sha256-C3U4N7+9vplzoJoevQe5Zeuz0TDmB6/miMwBJLzA3WA=";
+
+    preConfigure = ''
+      python bootstrap.py
+      cd build/scons
+    '';
+  };
+
+  scons_4_1_0 = make-scons {
+    version = "4.1.0";
+    hash = "sha256-ldus/9ghqAMB7A+NrHiCQm7saCdIpqzufGCLxWRhYKU=";
+
+    patches = [
+      ./env.patch
+    ];
+
+    postPatch = ''
+      substituteInPlace setup.cfg \
+        --replace "build/dist" "dist"
+    '';
+
+    preConfigure = ''
+      python scripts/scons.py
+    '';
+
+    postInstall = ''
+      mkdir -pv "$man/share/man/man1"
+      mv -v "$out/"*.1 "$man/share/man/man1/"
+    '';
+  };
+
+  scons_4_5_2 = make-scons {
+    version = "4.5.2";
+    hash = "sha256-vxJsz24jDsPcttwPXq9+ztc/N7W4Gkydgykk/FLgZLo=";
+
+    patches = [
+      ./env.patch
+    ];
+
+    postPatch = ''
+      substituteInPlace setup.cfg \
+        --replace "build/dist" "dist" \
+        --replace "build/doc/man/" ""
+    '';
+
+    preConfigure = ''
+      python scripts/scons.py
+    '';
+
+    postInstall = ''
+      mkdir -p "$man/share/man/man1"
+      mv "$out/"*.1 "$man/share/man/man1/"
+    '';
+  };
+}
diff --git a/pkgs/development/tools/build-managers/scons/make-scons.nix b/pkgs/development/tools/build-managers/scons/make-scons.nix
new file mode 100644
index 000000000000..45f918b73831
--- /dev/null
+++ b/pkgs/development/tools/build-managers/scons/make-scons.nix
@@ -0,0 +1,48 @@
+{ lib, fetchFromGitHub, python3 }:
+
+{ pname ? "scons"
+, version
+, hash
+, patches ? [ ]
+, setupHook ? ./setup-hook.sh
+, doCheck ? false
+, postPatch ? ""
+, preConfigure ? ""
+, postInstall ? ""
+}:
+
+python3.pkgs.buildPythonApplication {
+  inherit pname version
+    patches postPatch preConfigure postInstall setupHook doCheck;
+
+  src = fetchFromGitHub {
+    owner = "Scons";
+    repo = "scons";
+    rev = version;
+    inherit hash;
+  };
+
+  outputs = [ "out" "man" ];
+
+  passthru = {
+    # expose the used python version so tools using this (and extensing scos
+    # with other python modules) can use the exact same python version.
+    inherit python3;
+    python = python3;
+  };
+
+  meta = {
+    description = "An improved, cross-platform substitute for Make";
+    longDescription = ''
+      SCons is an Open Source software construction tool. Think of SCons as an
+      improved, cross-platform substitute for the classic Make utility with
+      integrated functionality similar to autoconf/automake and compiler caches
+      such as ccache. In short, SCons is an easier, more reliable and faster way
+      to build software.
+    '';
+    homepage = "https://scons.org/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
+# TODO: patch to get rid of distutils and other deprecations
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2358846a4bc8..08628d00c86e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19882,10 +19882,14 @@ with pkgs;
 
   sca2d = callPackage ../development/tools/sca2d {  };
 
+  scons-versions = callPackages ../development/tools/build-managers/scons { };
+  inherit (scons-versions)
+    scons_3_1_2
+    scons_4_1_0
+    scons_4_5_2;
+
   scons = scons_4_5_2;
-  scons_3_1_2 = callPackage ../development/tools/build-managers/scons/3.1.2.nix { };
-  scons_4_1_0 = callPackage ../development/tools/build-managers/scons/4.1.0.nix { };
-  scons_4_5_2 = callPackage ../development/tools/build-managers/scons/4.5.2.nix { };
+
 
   mill = callPackage ../development/tools/build-managers/mill { };
 
