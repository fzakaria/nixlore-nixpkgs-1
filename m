From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] libchewing: move Nix expression under pkgs/by-name
Date: Thu, 07 Nov 2024 12:23:56 +0000
Message-ID: <354218.patch.f4812de169a0@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/f4812de169a0ffd1a546bfa0833aa2d2f88d2765
X-GitHub-Login: yadokani389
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
index c9cf53dbae24..62ac5512cca5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20422,8 +20422,6 @@ with pkgs;
 
   libchardet = callPackage ../development/libraries/libchardet { };
 
-  libchewing = callPackage ../development/libraries/libchewing { };
-
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
 
   libcrafter = callPackage ../development/libraries/libcrafter { };
