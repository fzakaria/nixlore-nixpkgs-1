From: "Frank Lanitz" <frank@frank.uvena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebank: 5.8.1 -> 5.8.2
Date: Sat, 10 Aug 2024 08:24:19 +0000
Message-ID: <333633.patch.4f55ef68c774@nixpkgs.nixlore.dev>
In-Reply-To: <333633@nixpkgs.nixlore.dev>
References: <333633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333633/commits/4f55ef68c774216b046de064f323a0ce1a74ab11
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/homebank/default.nix |  8 ++-----
 .../office/homebank/fix-clang-build.diff      | 23 -------------------
 2 files changed, 2 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/office/homebank/fix-clang-build.diff

diff --git a/pkgs/applications/office/homebank/default.nix b/pkgs/applications/office/homebank/default.nix
index 5c21eeb72140..ef61bb15c301 100644
--- a/pkgs/applications/office/homebank/default.nix
+++ b/pkgs/applications/office/homebank/default.nix
@@ -3,16 +3,12 @@
 
 stdenv.mkDerivation rec {
   pname = "homebank";
-  version = "5.8.1";
+  version = "5.8.2";
   src = fetchurl {
     url = "https://www.gethomebank.org/public/sources/homebank-${version}.tar.gz";
-    hash = "sha256-YMNf6v40GuyP7Z3ksKh13A9cFnTF9YBP9xkKbGxT3AE=";
+    hash = "sha256-1CpForKKHXp6le8vVlObm22VTh2LqQlI9Qk4bwlzfLA=";
   };
 
-  patches = [
-    ./fix-clang-build.diff
-  ];
-
   nativeBuildInputs = [ pkg-config wrapGAppsHook3 intltool ];
   buildInputs = [ gtk libofx libsoup_3 adwaita-icon-theme];
 
diff --git a/pkgs/applications/office/homebank/fix-clang-build.diff b/pkgs/applications/office/homebank/fix-clang-build.diff
deleted file mode 100644
index 1b8c7fd359e2..000000000000
--- a/pkgs/applications/office/homebank/fix-clang-build.diff
+++ /dev/null
@@ -1,23 +0,0 @@
-C Standard says in 6.8.1:
-
-    labeled-statement:
-      identifier : statement
-      case constant-expression : statement
-      default : statement
-
-Notably, only expressions and no declarations are allowed. A common workaround for this
-is adding an empty statement.
-
-diff --git a/src/rep-budget.c b/src/rep-budget.c
-index eb5cce6..61e2e77 100644
---- a/src/rep-budget.c
-+++ b/src/rep-budget.c
-@@ -255,7 +255,7 @@ gint tmpmode;
- 	}
- 	else
- 	{
--libname:
-+libname: ;
- 	gchar *name;
- 	
- 		gtk_tree_model_get(model, iter, 
