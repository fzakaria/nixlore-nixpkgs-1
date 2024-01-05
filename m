From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xib2nib: migrate to by-name, refactor
Date: Fri, 05 Jan 2024 20:11:01 +0000
Message-ID: <278997.patch.a0979ec041ce@nixpkgs.nixlore.dev>
In-Reply-To: <278997@nixpkgs.nixlore.dev>
References: <278997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278997/commits/a0979ec041ce29e8e747f58461310beeec9b2f3e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xib2nib/package.nix        | 36 ++++++++++++++++++++++
 pkgs/development/tools/xib2nib/default.nix | 23 --------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 36 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/xi/xib2nib/package.nix
 delete mode 100644 pkgs/development/tools/xib2nib/default.nix

diff --git a/pkgs/by-name/xi/xib2nib/package.nix b/pkgs/by-name/xi/xib2nib/package.nix
new file mode 100644
index 000000000000..ad2aac682ae3
--- /dev/null
+++ b/pkgs/by-name/xi/xib2nib/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, boost
+, PlistCpp
+, pugixml
+}:
+
+stdenv.mkDerivation {
+  pname = "xib2nib";
+  version = "0-unstable-2017-04-12";
+
+  src = fetchFromGitHub {
+    owner = "matthewbauer";
+    repo = "xib2nib";
+    rev = "97c6a53aab83d919805efcae33cf80690e953d1e";
+    hash = "sha256-GMf/XQYYCzuX1rcU3l7bTxhGlCnZliHtZCqf14kThCA=";
+  };
+
+  buildInputs = [
+    boost
+    PlistCpp
+    pugixml
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ matthewbauer ];
+    description = "Compiles CocoaTouch .xib files into .nib";
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/xib2nib/default.nix b/pkgs/development/tools/xib2nib/default.nix
deleted file mode 100644
index b579e3674334..000000000000
--- a/pkgs/development/tools/xib2nib/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pugixml, boost, PlistCpp }:
-
-stdenv.mkDerivation {
-  pname = "xib2nib";
-  version = "unstable-2017-04-12";
-
-  src = fetchFromGitHub {
-    owner = "matthewbauer";
-    repo = "xib2nib";
-    rev = "97c6a53aab83d919805efcae33cf80690e953d1e";
-    sha256 = "08442f4xg7racknj35nr56a4c62gvdgdw55pssbkn2qq0rfzziqq";
-  };
-
-  buildInputs = [ PlistCpp pugixml boost ];
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = with lib; {
-    maintainers = with maintainers; [ matthewbauer ];
-    description = "Compiles CocoaTouch .xib files into .nib";
-    license = licenses.mit;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 939ef3b0819e..a4b71bcde1cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41671,8 +41671,6 @@ with pkgs;
 
   PlistCpp = callPackage ../development/libraries/PlistCpp { };
 
-  xib2nib = callPackage ../development/tools/xib2nib { };
-
   linode-cli = python3Packages.callPackage ../tools/virtualization/linode-cli { };
 
   hss = callPackage ../tools/networking/hss { };
