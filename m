From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libchewing: move Nix expression under pkgs/by-name
Date: Sat, 25 May 2024 09:07:04 +0000
Message-ID: <314538.patch.34bdc3a46a55@nixpkgs.nixlore.dev>
In-Reply-To: <314538@nixpkgs.nixlore.dev>
References: <314538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314538/commits/34bdc3a46a5591dc82c08dc64e9a7b608973cd89
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchewing/package.nix        | 25 +++++++++++++++++++
 .../libraries/libchewing/default.nix          | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/li/libchewing/package.nix
 delete mode 100644 pkgs/development/libraries/libchewing/default.nix

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
new file mode 100644
index 000000000000..7cfa864fc06f
--- /dev/null
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, sqlite, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "libchewing";
+  version = "unstable-2020-06-27";
+
+  src = fetchFromGitHub {
+    owner = "chewing";
+    repo = "libchewing";
+    rev = "452f6221fbad90c0706a3963b17e226216e40dd7";
+    sha256 = "sha256-w3/K2O/CU+XVzqzVCYJyq1vLgToN6iIUhJ9J7ia4p9E=";
+  };
+
+  buildInputs = [ sqlite ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Intelligent Chinese phonetic input method";
+    homepage = "https://chewing.im/";
+    license = licenses.lgpl21Only;
+    maintainers = [ maintainers.ericsagnes ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libchewing/default.nix b/pkgs/development/libraries/libchewing/default.nix
deleted file mode 100644
index 7cfa864fc06f..000000000000
--- a/pkgs/development/libraries/libchewing/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, sqlite, cmake }:
-
-stdenv.mkDerivation rec {
-  pname = "libchewing";
-  version = "unstable-2020-06-27";
-
-  src = fetchFromGitHub {
-    owner = "chewing";
-    repo = "libchewing";
-    rev = "452f6221fbad90c0706a3963b17e226216e40dd7";
-    sha256 = "sha256-w3/K2O/CU+XVzqzVCYJyq1vLgToN6iIUhJ9J7ia4p9E=";
-  };
-
-  buildInputs = [ sqlite ];
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = with lib; {
-    description = "Intelligent Chinese phonetic input method";
-    homepage = "https://chewing.im/";
-    license = licenses.lgpl21Only;
-    maintainers = [ maintainers.ericsagnes ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05aca9f4018f..0253ac57fa9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21910,8 +21910,6 @@ with pkgs;
 
   libchardet = callPackage ../development/libraries/libchardet { };
 
-  libchewing = callPackage ../development/libraries/libchewing { };
-
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
 
   libcrafter = callPackage ../development/libraries/libcrafter { };
