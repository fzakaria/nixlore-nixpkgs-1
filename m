From: "installer" <installer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] made postPatch loop work
Date: Tue, 08 Jul 2025 14:41:11 +0000
Message-ID: <423498.patch.8b5ecc954604@nixpkgs.nixlore.dev>
In-Reply-To: <423498@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498/commits/8b5ecc95460443071da0667b2de116fdc6bbd637
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli-nightly/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
index 3a14255dcd1a..b284f01011cc 100644
--- a/pkgs/by-name/ge/gemini-cli-nightly/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
@@ -30,11 +30,12 @@ buildNpmPackage (finalAttrs: {
   };
 
   postPatch = ''
-    for file in {,packages/cli,packages/core}package.json; do
-      substituteInPlace $file --replace-fail '"version": "0.1.5"' "version": "${finalAttrs.version}"'
+    for file in package.json packages/cli/package.json packages/core/package.json; do
+      substituteInPlace $file --replace-fail '"version": "0.1.5"' '"version": "${finalAttrs.version}"'
     done
   '';
 
+
   preBuild = ''
     mkdir -p packages/cli/src/generated
     # The TypeScript source file
