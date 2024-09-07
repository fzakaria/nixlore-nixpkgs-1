From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] vencord: fix update script
Date: Sat, 07 Sep 2024 20:41:17 +0000
Message-ID: <340374.patch.fa96240d8f74@nixpkgs.nixlore.dev>
In-Reply-To: <340374@nixpkgs.nixlore.dev>
References: <340374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340374/commits/fa96240d8f747ca914223715284e08db0d784a41
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 877d23c6b2fa0c29e1c22a5e064cefb886457b34)
---
 pkgs/by-name/ve/vencord/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 3301880f6a93..13b7e2278a5f 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -1,12 +1,15 @@
 {
+  curl,
   esbuild,
   fetchFromGitHub,
   git,
+  jq,
   lib,
-  nix-update-script,
+  nix-update,
   nodejs,
   pnpm,
   stdenv,
+  writeShellScript,
   buildWebExtension ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -69,7 +72,23 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  # We need to fetch the latest *tag* ourselves, as nix-update can only fetch the latest *releases* from GitHub
+  # Vencord had a single "devbuild" release that we do not care about
+  passthru.updateScript = writeShellScript "update-vencord" ''
+    export PATH="${
+      lib.makeBinPath [
+        curl
+        jq
+        nix-update
+      ]
+    }:$PATH"
+    ghTags=$(curl ''${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/Vendicated/Vencord/tags")
+    latestTag=$(echo "$ghTags" | jq -r .[0].name)
+
+    echo "Latest tag: $latestTag"
+
+    exec nix-update --version "$latestTag" "$@"
+  '';
 
   meta = with lib; {
     description = "Vencord web extension";
