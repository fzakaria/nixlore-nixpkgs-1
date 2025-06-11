From: "bndlfm" <firefliesandlightningbugs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] added fish-ai.nix
Date: Wed, 11 Jun 2025 17:29:07 +0000
Message-ID: <415903.patch.e80dd295c041@nixpkgs.nixlore.dev>
In-Reply-To: <415903@nixpkgs.nixlore.dev>
References: <415903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415903/commits/e80dd295c0412710c9caf3ed67503c2e118e2f6b
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fish-ai.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/shells/fish/plugins/fish-ai.nix b/pkgs/shells/fish/plugins/fish-ai.nix
index e24d80a7f742..b3e60e15b561 100644
--- a/pkgs/shells/fish/plugins/fish-ai.nix
+++ b/pkgs/shells/fish/plugins/fish-ai.nix
@@ -13,20 +13,19 @@ buildFishPlugin rec {
     owner = "Realiserad";
     repo = pname;
     rev = "v1.8.0";
-    sha256 = "";
+    sha256 = lib.fakeSha256;
   };
 
   postPatch = let
-    pyPlug= "./src/fish-ai";
-    fshFunc = "./functions";
+    funcDir = "./functions";
   in /*sh*/
     ''
-      substituteInPlace ${fshFunc}/_fish_ai_autocomplete.fish \
-                        ${fshFunc}/_fish_ai_codify.fish \
-                        ${fshFunc}/_fish_ai_explain.fish \
-                        ${fshFunc}/_fish_ai_fix.fish \
-                        ${fshFunc}/fish_ai_switch_context.fish \
-                        --replace-fail "~/.fish-ai/bin" $out/bin
+      substituteInPlace ${funcDir}/_fish_ai_autocomplete.fish \
+                        ${funcDir}/_fish_ai_codify.fish \
+                        ${funcDir}/_fish_ai_explain.fish \
+                        ${funcDir}/_fish_ai_fix.fish \
+                        ${funcDir}/fish_ai_switch_context.fish \
+                        --replace-fail "~/.fish-ai/bin" "$out/bin"
     '';
 
   #buildFishplugin will only move the .fish files, but bass also relies on python
@@ -43,6 +42,6 @@ buildFishPlugin rec {
     description = " Supercharge your command line with LLMs and get shell scripting assistance in Fish. 💪";
     homepage = "https://github.com/Realiserad/fish-ai";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ bndlfm ];
   };
 }
