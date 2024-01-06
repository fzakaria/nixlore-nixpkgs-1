From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] emacs.pkgs.yes-no: convert to melpaBuild
Date: Sat, 06 Jan 2024 16:57:27 +0000
Message-ID: <279195.patch.2b190921ea70@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/2b190921ea702ff321113226de76fa78c56da513
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/yes-no/default.nix        | 39 +++++++++++++------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
index 2b51332c30d4..a84f7dce71a4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
@@ -1,19 +1,36 @@
-{ lib, fetchurl, trivialBuild }:
+{ lib
+, fetchFromGitHub
+, melpaBuild
+, writeText
+}:
 
-trivialBuild {
+let
   pname = "yes-no";
-  version = "2017-10-01";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/143bcaeb679a8fa8a548e92a5a9d5c2baff50d9c/yes-no.el";
-    sha256 = "03w4wfx885y89ckyd5d95n2571nmmzrll6kr0yan3ip2aw28xq3i";
+  ename = "yes-no";
+  version = "20240107.122";
+  src = fetchFromGitHub {
+    owner = "emacsmirror";
+    repo = "emacswiki.org";
+    rev = "02dbe9aa48c735cfcc7e977ea8fe512328666cad";
+    hash = "sha256-J7JbAUwlf0dQlKx613bdmwRNI0qs7INJuj7FEm5uvBU=";
   };
+in
+melpaBuild {
+  inherit pname ename version src;
+
+  commit = src.rev;
+
+  recipe = writeText "recipe" ''
+    (yes-no
+     :repo "emacsmirror/emacswiki.org"
+     :fetcher github
+     :files ("yes-no.el"))
+  '';
 
-  meta = with lib; {
+  meta = {
     description = "Specify use of `y-or-n-p' or `yes-or-no-p' on a case-by-case basis";
     homepage = "https://www.emacswiki.org/emacs/yes-no.el";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ jcs090218 ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jcs090218 ];
   };
 }
