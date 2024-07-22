From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.rect-mark: adopted by AndersonTorres
Date: Mon, 22 Jul 2024 21:34:29 +0000
Message-ID: <329248.patch.2923c0c14a33@nixpkgs.nixlore.dev>
In-Reply-To: <329248@nixpkgs.nixlore.dev>
References: <329248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329248/commits/2923c0c14a33c78a2f195fa8cef4df84d0b825bc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of rec
- implement passthru.updateScript
---
 .../manual-packages/rect-mark/default.nix             | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
index 890893115b1c..aee5c8ba2dbf 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
@@ -2,11 +2,15 @@
   lib,
   melpaBuild,
   fetchFromGitHub,
+  gitUpdater,
 }:
 
-melpaBuild rec {
-  pname = "rect-mark";
+let
   version = "1.4";
+in
+melpaBuild {
+  pname = "rect-mark";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "emacsmirror";
@@ -15,9 +19,12 @@ melpaBuild rec {
     hash = "sha256-/8T1VTYkKUxlNWXuuS54S5jpl4UxJBbgSuWc17a/VyM=";
   };
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     homepage = "http://emacswiki.org/emacs/RectangleMark";
     description = "Mark a rectangle of text with highlighting";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
   };
 }
