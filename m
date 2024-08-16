From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] coqPackages.serapi: remove with statements
Date: Fri, 16 Aug 2024 21:29:41 +0000
Message-ID: <335232.patch.1dbcead1d720@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/1dbcead1d720190c58cf9579bb795ccfe74752ed
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/serapi/default.nix            | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/coq-modules/serapi/default.nix b/pkgs/development/coq-modules/serapi/default.nix
index ac61e4eed018..d8077640d6e1 100644
--- a/pkgs/development/coq-modules/serapi/default.nix
+++ b/pkgs/development/coq-modules/serapi/default.nix
@@ -15,23 +15,22 @@ let
   };
 in
 
-(with lib; mkCoqDerivation {
+(mkCoqDerivation {
   pname = "serapi";
   repo = "coq-serapi";
   inherit version release;
 
-  defaultVersion =  with versions;
-    lib.switch coq.version [
-      { case = isEq "8.19"; out = "8.19.0+0.19.3"; }
-      { case = isEq "8.18"; out = "8.18.0+0.18.3"; }
-      { case = isEq "8.17"; out = "8.17.0+0.17.3"; }
-      { case = isEq "8.16"; out = "8.16.0+0.16.3"; }
-      { case = isEq "8.15"; out = "8.15.0+0.15.0"; }
-      { case = isEq "8.14"; out = "8.14.0+0.14.0"; }
-      { case = isEq "8.13"; out = "8.13.0+0.13.0"; }
-      { case = isEq "8.12"; out = "8.12.0+0.12.1"; }
-      { case = isEq "8.11"; out = "8.11.0+0.11.1"; }
-      { case = isEq "8.10"; out = "8.10.0+0.7.2";  }
+  defaultVersion = lib.switch coq.version [
+      { case = lib.versions.isEq "8.19"; out = "8.19.0+0.19.3"; }
+      { case = lib.versions.isEq "8.18"; out = "8.18.0+0.18.3"; }
+      { case = lib.versions.isEq "8.17"; out = "8.17.0+0.17.3"; }
+      { case = lib.versions.isEq "8.16"; out = "8.16.0+0.16.3"; }
+      { case = lib.versions.isEq "8.15"; out = "8.15.0+0.15.0"; }
+      { case = lib.versions.isEq "8.14"; out = "8.14.0+0.14.0"; }
+      { case = lib.versions.isEq "8.13"; out = "8.13.0+0.13.0"; }
+      { case = lib.versions.isEq "8.12"; out = "8.12.0+0.12.1"; }
+      { case = lib.versions.isEq "8.11"; out = "8.11.0+0.11.1"; }
+      { case = lib.versions.isEq "8.10"; out = "8.10.0+0.7.2";  }
     ] null;
 
   useDune = true;
