From: "Laurent Flaster" <laurentf84@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/by-name/ge/gemini-cli-nightly/package.nix
Date: Tue, 08 Jul 2025 14:41:06 +0000
Message-ID: <423498.patch.8a58273767ce@nixpkgs.nixlore.dev>
In-Reply-To: <423498@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498/commits/8a58273767cecb88d1cced4af0cc201e84e98c06
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ge/gemini-cli-nightly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
index 2b96a45cf60d..e80089d58ad3 100644
--- a/pkgs/by-name/ge/gemini-cli-nightly/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
@@ -31,9 +31,9 @@ buildNpmPackage (finalAttrs: {
   };
 
   postPatch = ''
-    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' package.json
-    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' packages/cli/package.json
-    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' packages/core/package.json
+    for file in {,packages/cli,packages/core}package.json; do
+      substituteInPlace $file --replace-fail '"version": "0.1.5"' "version": "${finalAttrs.version}"'
+    done
   '';
 
   preBuild = ''
