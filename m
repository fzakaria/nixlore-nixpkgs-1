From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli11: pkgs/development -> pkgs/by-name, refactor
Date: Fri, 10 May 2024 21:02:57 +0000
Message-ID: <310676.patch.9dd5ff0b82e0@nixpkgs.nixlore.dev>
In-Reply-To: <310676@nixpkgs.nixlore.dev>
References: <310676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310676/commits/9dd5ff0b82e0db3c1eeaf56649ba1f98b1b8ced2
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fix and enable strictDeps.
* Apply RFC linter.
* Move to pkgs by-name.
* Use finalAttrs.
---
 pkgs/by-name/cl/cli11/package.nix             | 40 +++++++++++++++++++
 pkgs/development/tools/misc/cli11/default.nix | 36 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 40 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/cl/cli11/package.nix
 delete mode 100644 pkgs/development/tools/misc/cli11/default.nix

diff --git a/pkgs/by-name/cl/cli11/package.nix b/pkgs/by-name/cl/cli11/package.nix
new file mode 100644
index 000000000000..d88470fa4d51
--- /dev/null
+++ b/pkgs/by-name/cl/cli11/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  catch2,
+  cmake,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cli11";
+  version = "2.3.2";
+
+  src = fetchFromGitHub {
+    owner = "CLIUtils";
+    repo = "CLI11";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-x3/kBlf5LdzkTO4NYOKanZBfcU4oK+fJw9L7cf88LsY=";
+  };
+
+  buildInputs = [ catch2 ];
+  nativeBuildInputs = [ cmake ];
+
+  nativeCheckInputs = [
+    boost
+    python3
+  ];
+
+  doCheck = true;
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "Command line parser for C++11";
+    homepage = "https://github.com/CLIUtils/CLI11";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ];
+    license = licenses.bsd3;
+  };
+})
diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
deleted file mode 100644
index 8c4c58c052b0..000000000000
--- a/pkgs/development/tools/misc/cli11/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, boost
-, catch2
-, cmake
-, gtest
-, python3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cli11";
-  version = "2.3.2";
-
-  src = fetchFromGitHub {
-    owner = "CLIUtils";
-    repo = "CLI11";
-    rev = "v${version}";
-    sha256 = "sha256-x3/kBlf5LdzkTO4NYOKanZBfcU4oK+fJw9L7cf88LsY=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  nativeCheckInputs = [ boost python3 catch2 ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Command line parser for C++11";
-    homepage = "https://github.com/CLIUtils/CLI11";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ ];
-    license = licenses.bsd3;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31c8d9ad3f1b..4e1953d16bc7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18555,8 +18555,6 @@ with pkgs;
 
   sigrok-firmware-fx2lafw = callPackage ../development/tools/sigrok-firmware-fx2lafw { };
 
-  cli11 = callPackage ../development/tools/misc/cli11 { };
-
   datree = callPackage ../development/tools/datree { };
 
   detekt = callPackage ../development/tools/detekt { };
