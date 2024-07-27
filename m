From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint-rule-terminology: 5.0.0 -> 5.2.16
Date: Sat, 27 Jul 2024 23:30:36 +0000
Message-ID: <330533.patch.eeed507ffd06@nixpkgs.nixlore.dev>
In-Reply-To: <330533@nixpkgs.nixlore.dev>
References: <330533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330533/commits/eeed507ffd065a054b375e80157380d597bbd4ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/textlint-rule-terminology/package.nix     | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/te/textlint-rule-terminology/package.nix b/pkgs/by-name/te/textlint-rule-terminology/package.nix
index 824f7b962e4e..f2aa89bdd3bc 100644
--- a/pkgs/by-name/te/textlint-rule-terminology/package.nix
+++ b/pkgs/by-name/te/textlint-rule-terminology/package.nix
@@ -6,20 +6,18 @@
   textlint-rule-terminology,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "textlint-rule-terminology";
-  version = "5.0.0";
+  version = "5.2.16";
 
   src = fetchFromGitHub {
     owner = "sapegin";
     repo = "textlint-rule-terminology";
-    tag = "v${version}";
-    hash = "sha256-/NuKZSugizP4b2LFNqPrTvoXNE4D1sytU2B7T40ZASQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XtyPOK2nrtlUQO6cx+ozVj27jvezCAKQ/+E0UDriCQw=";
   };
 
-  npmDepsHash = "sha256-FQr7E6ZSJxj/ide+3JJwc27x15L1bAIAlPnMl8hdQ8w=";
-
-  dontNpmBuild = true;
+  npmDepsHash = "sha256-ZUM+zNl9kgEu0KHIVmnLDZ+1PJPE2e2wP6Hofe/9zPQ=";
 
   passthru.tests = textlint.testPackages {
     rule = textlint-rule-terminology;
@@ -29,8 +27,8 @@ buildNpmPackage rec {
   meta = {
     description = "Textlint rule to check correct terms spelling";
     homepage = "https://github.com/sapegin/textlint-rule-terminology";
-    changelog = "https://github.com/sapegin/textlint-rule-terminology/releases/tag/v${version}";
+    changelog = "https://github.com/sapegin/textlint-rule-terminology/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
   };
-}
+})
