From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] emacs.pkgs.sunrise-commander: convert to melpaBuild
Date: Sat, 06 Jan 2024 16:57:26 +0000
Message-ID: <279195.patch.03ac3ddeccdd@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/03ac3ddeccdd2efe205b2295f61b00b97d3272b7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sunrise-commander/default.nix             | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
index 035f17d6415a..5ee4b82c170c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
@@ -1,12 +1,13 @@
 { lib
-, trivialBuild
 , fetchFromGitHub
-, emacs
+, melpaBuild
+, writeText
 }:
 
-trivialBuild {
+let
   pname = "sunrise-commander";
-  version = "unstable=2021-09-27";
+  ename = "sunrise";
+  version = "20210924.1620";
 
   src = fetchFromGitHub {
     owner = "sunrise-commander";
@@ -14,10 +15,23 @@ trivialBuild {
     rev = "16e6df7e86c7a383fb4400fae94af32baf9cb24e";
     hash = "sha256-D36qiRi5OTZrBtJ/bD/javAWizZ8NLlC/YP4rdLCSsw=";
   };
+in
+melpaBuild {
+  inherit pname ename version src;
 
-  buildInputs = [
-    emacs
-  ];
+  commit = src.rev;
+
+  outputs = [ "out" "doc" ];
+
+  recipe = writeText "recipe" ''
+    (sunrise
+     :repo "sunrise-commander/sunrise-commander"
+     :fetcher github)
+  '';
+
+  postInstall = ''
+    install -Dm644 ${src}/README.md -t $doc/share/doc/emacs-sunrise-${version}/
+  '';
 
   meta = {
     homepage = "https://github.com/sunrise-commander/sunrise-commander/";
