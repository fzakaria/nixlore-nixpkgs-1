From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qnial: migrate to by-name
Date: Tue, 09 Jul 2024 14:45:18 +0000
Message-ID: <325870.patch.35644e53d7a0@nixpkgs.nixlore.dev>
In-Reply-To: <325870@nixpkgs.nixlore.dev>
References: <325870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325870/commits/35644e53d7a0b486ea69bc84b98ad20853e64a0a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qn/qnial/package.nix             | 40 +++++++++++++++++++
 .../interpreters/qnial/default.nix            | 40 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/qn/qnial/package.nix
 delete mode 100644 pkgs/development/interpreters/qnial/default.nix

diff --git a/pkgs/by-name/qn/qnial/package.nix b/pkgs/by-name/qn/qnial/package.nix
new file mode 100644
index 000000000000..a23f1665e5cc
--- /dev/null
+++ b/pkgs/by-name/qn/qnial/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, unzip, pkg-config, makeWrapper, ncurses, libxcrypt }:
+
+stdenv.mkDerivation {
+  pname = "qnial";
+  version = "6.3";
+
+  src = fetchFromGitHub {
+    sha256 = "0426hb8w0wpkisvmf3danj656j6g7rc6v91gqbgzkcj485qjaliw";
+    rev = "cfe8720a4577d6413034faa2878295431bfe39f8";
+    repo = "qnial";
+    owner = "vrthra";
+  };
+
+  nativeBuildInputs = [ makeWrapper unzip pkg-config ];
+
+  preConfigure = ''
+    cd build;
+  '';
+
+  installPhase = ''
+    cd ..
+    mkdir -p $out/bin $out/lib
+    cp build/nial $out/bin/
+    cp -r niallib $out/lib/
+  '';
+
+  buildInputs = [
+     ncurses
+     libxcrypt
+  ];
+
+  meta = {
+    description = "Array language from Nial Systems";
+    mainProgram = "nial";
+    homepage = "https://github.com/vrthra/qnial";
+    license = lib.licenses.artistic1;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/interpreters/qnial/default.nix b/pkgs/development/interpreters/qnial/default.nix
deleted file mode 100644
index a23f1665e5cc..000000000000
--- a/pkgs/development/interpreters/qnial/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, unzip, pkg-config, makeWrapper, ncurses, libxcrypt }:
-
-stdenv.mkDerivation {
-  pname = "qnial";
-  version = "6.3";
-
-  src = fetchFromGitHub {
-    sha256 = "0426hb8w0wpkisvmf3danj656j6g7rc6v91gqbgzkcj485qjaliw";
-    rev = "cfe8720a4577d6413034faa2878295431bfe39f8";
-    repo = "qnial";
-    owner = "vrthra";
-  };
-
-  nativeBuildInputs = [ makeWrapper unzip pkg-config ];
-
-  preConfigure = ''
-    cd build;
-  '';
-
-  installPhase = ''
-    cd ..
-    mkdir -p $out/bin $out/lib
-    cp build/nial $out/bin/
-    cp -r niallib $out/lib/
-  '';
-
-  buildInputs = [
-     ncurses
-     libxcrypt
-  ];
-
-  meta = {
-    description = "Array language from Nial Systems";
-    mainProgram = "nial";
-    homepage = "https://github.com/vrthra/qnial";
-    license = lib.licenses.artistic1;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e1c0e799088..268f9453682a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12044,8 +12044,6 @@ with pkgs;
 
   qlog = qt6Packages.callPackage ../applications/radio/qlog { };
 
-  qnial = callPackage ../development/interpreters/qnial { };
-
   quickbms = pkgsi686Linux.callPackage ../tools/archivers/quickbms { };
 
   q-text-as-data = callPackage ../tools/misc/q-text-as-data { };
