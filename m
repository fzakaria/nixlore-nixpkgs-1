From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] armips: migrate to by-name
Date: Sat, 31 May 2025 16:57:45 +0000
Message-ID: <412719.patch.c670990e329f@nixpkgs.nixlore.dev>
In-Reply-To: <412719@nixpkgs.nixlore.dev>
References: <412719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412719/commits/c670990e329f5014c3e04facd0ba3d541844649f
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armips/package.nix            | 37 +++++++++++++++++++
 pkgs/development/compilers/armips/default.nix | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/ar/armips/package.nix
 delete mode 100644 pkgs/development/compilers/armips/default.nix

diff --git a/pkgs/by-name/ar/armips/package.nix b/pkgs/by-name/ar/armips/package.nix
new file mode 100644
index 000000000000..c8386845b35a
--- /dev/null
+++ b/pkgs/by-name/ar/armips/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "armips";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "Kingcom";
+    repo = "armips";
+    rev = "v${version}";
+    sha256 = "sha256-L+Uxww/WtvDJn1xZqoqA6Pkzq/98sy1qTxZbv6eEjbA=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp armips $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Kingcom/armips";
+    description = "Assembler for various ARM and MIPS platforms";
+    mainProgram = "armips";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marius851000 ];
+  };
+}
diff --git a/pkgs/development/compilers/armips/default.nix b/pkgs/development/compilers/armips/default.nix
deleted file mode 100644
index c8386845b35a..000000000000
--- a/pkgs/development/compilers/armips/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "armips";
-  version = "0.11.0";
-
-  src = fetchFromGitHub {
-    owner = "Kingcom";
-    repo = "armips";
-    rev = "v${version}";
-    sha256 = "sha256-L+Uxww/WtvDJn1xZqoqA6Pkzq/98sy1qTxZbv6eEjbA=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp armips $out/bin
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/Kingcom/armips";
-    description = "Assembler for various ARM and MIPS platforms";
-    mainProgram = "armips";
-    license = licenses.mit;
-    maintainers = with maintainers; [ marius851000 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4db4c33be0..23561a2170e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4936,7 +4936,7 @@ with pkgs;
     jdk = jdk8;
   };
 
-  armips = callPackage ../development/compilers/armips {
+  armips = callPackage ../by-name/ar/armips/package.nix {
     stdenv = gcc10Stdenv;
   };
 
