From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Fail if there's no binary to link
Date: Sun, 10 Nov 2024 22:57:51 +0000
Message-ID: <355089.patch.d0bb1406018d@nixpkgs.nixlore.dev>
In-Reply-To: <355089@nixpkgs.nixlore.dev>
References: <355089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355089/commits/d0bb1406018d49f99cc9b1f7622b60440c09e3c0
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix |  2 +-
 .../editors/rstudio/fix-resources-path.patch  | 19 -------------------
 2 files changed, 1 insertion(+), 20 deletions(-)
 delete mode 100644 pkgs/applications/editors/rstudio/fix-resources-path.patch

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index eec4c9d7d265..5c2caefd0d6b 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -207,7 +207,7 @@ in
       for f in {${if server
         then "crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server"
         else "diagnostics,rpostback,rstudio"}}; do
-        ln -s $out/lib/rstudio/bin/$f $out/bin
+        ln $out/lib/rstudio/bin/$f $out/bin
       done
 
       for f in .gitignore .Rbuildignore LICENSE README; do
diff --git a/pkgs/applications/editors/rstudio/fix-resources-path.patch b/pkgs/applications/editors/rstudio/fix-resources-path.patch
deleted file mode 100644
index 24f8b3cb51b9..000000000000
--- a/pkgs/applications/editors/rstudio/fix-resources-path.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- a/src/cpp/desktop/DesktopOptions.cpp
-+++ b/src/cpp/desktop/DesktopOptions.cpp
-@@ -499,15 +499,9 @@
- {
-    if (resourcesPath_.isEmpty())
-    {
--#ifdef RSTUDIO_PACKAGE_BUILD
-       // release configuration: the 'resources' folder is
-       // part of the supporting files folder
--      resourcesPath_ = supportingFilePath().completePath("resources");
--#else
--      // developer configuration: the 'resources' folder is
--      // a sibling of the RStudio executable
--      resourcesPath_ = scriptsPath().completePath("resources");
--#endif
-+      resourcesPath_ = supportingFilePath().completePath("resources");
-    }
-
-    return resourcesPath_;
