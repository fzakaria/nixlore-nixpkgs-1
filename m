From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] otus-lisp: move to by-name structure
Date: Sun, 26 Nov 2023 14:45:39 +0000
Message-ID: <270157.patch.7beab0f407b7@nixpkgs.nixlore.dev>
In-Reply-To: <270157@nixpkgs.nixlore.dev>
References: <270157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270157/commits/7beab0f407b735bb9a9be2c753ab2946a81cccdf
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otus-lisp/package.nix         | 25 +++++++++++++++++++
 .../compilers/otus-lisp/default.nix           | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/ot/otus-lisp/package.nix
 delete mode 100644 pkgs/development/compilers/otus-lisp/default.nix

diff --git a/pkgs/by-name/ot/otus-lisp/package.nix b/pkgs/by-name/ot/otus-lisp/package.nix
new file mode 100644
index 000000000000..5338734e6c6d
--- /dev/null
+++ b/pkgs/by-name/ot/otus-lisp/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, xxd }:
+
+stdenv.mkDerivation rec {
+  pname = "otus-lisp";
+  version = "2.4";
+
+  src = fetchFromGitHub {
+    owner = "yuriy-chumak";
+    repo = "ol";
+    rev = version;
+    sha256 = "sha256-+6qH1BhvMkuG2rUOfo9qMjMjhCib9KONQTBWS27c3Ts=";
+  };
+
+  nativeBuildInputs = [ xxd ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "A purely functional dialect of Lisp";
+    homepage = "https://yuriy-chumak.github.io/ol/";
+    license = with lib.licenses; [ mit lgpl3Only ]; # dual licensed
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ nagy ];
+  };
+}
diff --git a/pkgs/development/compilers/otus-lisp/default.nix b/pkgs/development/compilers/otus-lisp/default.nix
deleted file mode 100644
index 5338734e6c6d..000000000000
--- a/pkgs/development/compilers/otus-lisp/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, xxd }:
-
-stdenv.mkDerivation rec {
-  pname = "otus-lisp";
-  version = "2.4";
-
-  src = fetchFromGitHub {
-    owner = "yuriy-chumak";
-    repo = "ol";
-    rev = version;
-    sha256 = "sha256-+6qH1BhvMkuG2rUOfo9qMjMjhCib9KONQTBWS27c3Ts=";
-  };
-
-  nativeBuildInputs = [ xxd ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    description = "A purely functional dialect of Lisp";
-    homepage = "https://yuriy-chumak.github.io/ol/";
-    license = with lib.licenses; [ mit lgpl3Only ]; # dual licensed
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ nagy ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 573dbfd78d5b..e6b438fd50bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3306,8 +3306,6 @@ with pkgs;
 
   owl-lisp = callPackage ../development/compilers/owl-lisp { };
 
-  otus-lisp = callPackage ../development/compilers/otus-lisp { };
-
   ascii = callPackage ../tools/text/ascii { };
 
   asciinema = callPackage ../tools/misc/asciinema { };
