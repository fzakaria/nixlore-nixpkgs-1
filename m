From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] emacs.pkgs.git-undo: convert to melpaBuild
Date: Sat, 06 Jan 2024 16:57:28 +0000
Message-ID: <279195.patch.e2172c127768@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/e2172c127768e0b92c47b882082804ccc10cd491
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/git-undo/default.nix      | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
index b8bbe7db577b..dd96d56ebb99 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
@@ -1,25 +1,36 @@
 { lib
 , fetchFromGitHub
-, emacs
-, trivialBuild
+, melpaBuild
+, writeText
 }:
 
-trivialBuild {
+let
   pname = "git-undo";
-  version = "0.pre+unstable=2019-12-21";
+  ename = "git-undo";
+  version = "20231224.2002";
 
   src = fetchFromGitHub {
     owner = "jwiegley";
     repo = "git-undo-el";
-    rev = "cf31e38e7889e6ade7d2d2b9f8719fd44f52feb5";
-    sha256 = "sha256-cVkK9EF6qQyVV3uVqnBEjF8e9nEx/8ixnM8PvxqCyYE=";
+    rev = "3d9c95fc40a362eae4b88e20ee21212d234a9ee6";
+    hash = "sha256-cVkK9EF6qQyVV3uVqnBEjF8e9nEx/8ixnM8PvxqCyYE=";
   };
+in
+melpaBuild {
+  inherit pname ename version src;
 
-  meta = with lib; {
+  recipe = writeText "" ''
+    (git-undo
+     :repo "jwiegley/git-undo-el"
+     :fetcher github)
+  '';
+
+  commit = src.rev;
+
+  meta = {
     homepage = "https://github.com/jwiegley/git-undo-el";
     description = "Revert region to most recent Git-historical version";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ leungbk ];
-    inherit (emacs.meta) platforms;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ leungbk ];
   };
 }
