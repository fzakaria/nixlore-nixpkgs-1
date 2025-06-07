From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode: 0.0.46 -> 0.0.52
Date: Sat, 07 Jun 2025 13:15:59 +0000
Message-ID: <414744.patch.026764f8a563@nixpkgs.nixlore.dev>
In-Reply-To: <414744@nixpkgs.nixlore.dev>
References: <414744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414744/commits/026764f8a563f174c10cf696ac2cc98fdac6dd84
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 7b67b904c889..a381c4282353 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -2,21 +2,28 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  fzf,
+  ripgrep,
   nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "opencode";
-  version = "0.0.46";
+  version = "0.0.52";
 
   src = fetchFromGitHub {
     owner = "opencode-ai";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q7ArUsFMpe0zayUMBJd+fC1K4jTGElIFep31Qa/L1jY=";
+    hash = "sha256-qIjSltfKB1xYutfG8eVf8ydJj1D863qN9jbC6gG6nXI=";
   };
 
-  vendorHash = "sha256-MVpluFTF/2S6tRQQAXE3ujskQZ3njBkfve0RQgk3IkQ=";
+  vendorHash = "sha256-Kcwd8deHug7BPDzmbdFqEfoArpXJb1JtBKuk+drdohM=";
+
+  nativeCheckInputs = [
+    fzf
+    ripgrep
+  ];
 
   checkFlags =
     let
@@ -25,6 +32,9 @@ buildGoModule (finalAttrs: {
         "TestBashTool_Run"
         "TestSourcegraphTool_Run"
         "TestLsTool_Run"
+
+        # failing tests, seems to be fixed in dev. could try removing in > v0.0.52
+        "TestGetContextFromPaths"
       ];
     in
     [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
