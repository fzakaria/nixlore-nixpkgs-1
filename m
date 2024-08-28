From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint-rule-stop-words: 5.0.0 -> 5.2.0
Date: Wed, 28 Aug 2024 23:51:16 +0000
Message-ID: <338061.patch.c1f8aad5d869@nixpkgs.nixlore.dev>
In-Reply-To: <338061@nixpkgs.nixlore.dev>
References: <338061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338061/commits/c1f8aad5d869c9783c0964ba477d1386edd698d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/textlint-rule-stop-words/package.nix      | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/te/textlint-rule-stop-words/package.nix b/pkgs/by-name/te/textlint-rule-stop-words/package.nix
index 1b61f6c97ef4..8e2d3e8b3090 100644
--- a/pkgs/by-name/te/textlint-rule-stop-words/package.nix
+++ b/pkgs/by-name/te/textlint-rule-stop-words/package.nix
@@ -6,20 +6,18 @@
   textlint-rule-stop-words,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "textlint-rule-stop-words";
-  version = "5.0.0";
+  version = "5.2.0";
 
   src = fetchFromGitHub {
     owner = "sapegin";
     repo = "textlint-rule-stop-words";
-    tag = "v${version}";
-    hash = "sha256-e9jTbDULOs0DwtT9UZp7k5+RR5Ab/x/sizIvs1MrmZs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QN3IptBxX/GTaySWQt43k6UDCKiG4Lp8MowHZ9EPRVQ=";
   };
 
-  npmDepsHash = "sha256-t9PPHFIiY4vw0ocw6nMuaeYuYWxbc1Pzo0R6bqIsHeI=";
-
-  dontNpmBuild = true;
+  npmDepsHash = "sha256-UEiSMHZ8tvq/CoRA/wuV7bEZ6Njj3+cjoz139JH46Ks=";
 
   passthru.tests = textlint.testPackages {
     rule = textlint-rule-stop-words;
@@ -29,8 +27,8 @@ buildNpmPackage rec {
   meta = {
     description = "Textlint rule to find filler words, buzzwords and clichés";
     homepage = "https://github.com/sapegin/textlint-rule-stop-words";
-    changelog = "https://github.com/sapegin/textlint-rule-stop-words/releases/tag/v${version}";
+    changelog = "https://github.com/sapegin/textlint-rule-stop-words/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
   };
-}
+})
