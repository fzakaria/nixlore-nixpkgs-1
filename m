From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] fset: remove override - use version from quicklisp
Date: Sun, 20 Oct 2024 01:20:25 +0000
Message-ID: <349892.patch.2bcbbf923885@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/2bcbbf923885355a710b413588d983b7da38eca8
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index cd26231f263c..a1d1630937e0 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -427,19 +427,8 @@ let
     meta.mainProgram = "qlot";
   };
 
-  fset = super.fset.overrideLispAttrs (old: rec {
-    version = "1.4.0";
-    src = pkgs.fetchFromGitHub {
-      owner = "slburson";
-      repo = "fset";
-      rev = "v${version}";
-      hash = "sha256-alO8Ek5Xpyl5N99/LgyIZ50aoRbY7bKh3XBntFV6Q5k=";
-    };
-    lispLibs = with super; [
-      self.misc-extensions
-      mt19937
-      named-readtables
-    ];
+  fset = super.fset.overrideLispAttrs (oa: {
+    systems = [ "fset" "fset/test" ];
     meta = {
       description = "functional collections library";
       homepage = "https://gitlab.common-lisp.net/fset/fset/-/wikis/home";
