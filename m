From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] emacs.pkgs.evil-markdown: convert to melpaBuild
Date: Sat, 06 Jan 2024 16:57:29 +0000
Message-ID: <279195.patch.ef4393230bb1@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/ef4393230bb145943a4bf1172c16ae2f0cf8c99f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/evil-markdown/default.nix | 34 ++++++++++++-------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
index d4079a53dcaa..1f6dc680d5b6 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
@@ -1,34 +1,42 @@
 { lib
-, trivialBuild
-, fetchFromGitHub
-, emacs
 , evil
+, fetchFromGitHub
 , markdown-mode
+, melpaBuild
+, writeText
 }:
 
-trivialBuild rec {
+let
   pname = "evil-markdown";
-  version = "0.pre+unstable=2021-07-21";
-
+  ename = "evil-markdown";
+  version = "20210721.723";
   src = fetchFromGitHub {
     owner = "Somelauw";
     repo = "evil-markdown";
     rev = "8e6cc68af83914b2fa9fd3a3b8472573dbcef477";
     hash = "sha256-HBBuZ1VWIn6kwK5CtGIvHM1+9eiNiKPH0GUsyvpUVN8=";
   };
+in
+melpaBuild {
+  inherit pname ename version src;
 
-  buildInputs = propagatedUserEnvPkgs;
-
-  propagatedUserEnvPkgs = [
+  packageRequires = [
     evil
     markdown-mode
   ];
 
-  meta = with lib; {
+  commit = src.rev;
+
+  recipe = writeText "recipe" ''
+    (evil-markdown
+     :repo "Somelauw/evil-markdown"
+     :fetcher github)
+  '';
+
+  meta = {
     homepage = "https://github.com/Somelauw/evil-markdown";
     description = "Integrates Emacs evil and markdown";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ leungbk ];
-    inherit (emacs.meta) platforms;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ leungbk ];
   };
 }
