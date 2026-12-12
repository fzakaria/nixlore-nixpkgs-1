From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emmet-language-server: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:59:13 +0000
Message-ID: <601294.patch.1f5ed1a58053@nixpkgs.nixlore.dev>
In-Reply-To: <601294@nixpkgs.nixlore.dev>
References: <601294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601294/commits/1f5ed1a58053928a260b344192ed1fe8ba9304e2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmet-language-server/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index 875afde70bfa..81d2d24e76d0 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -32,6 +32,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-FbwciSGn/W8xQhTU2rHdYIX01wUAqcgY67za8n5AMcM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     nodejs-slim
     pnpmConfigHook
@@ -39,6 +42,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     pnpm
   ];
 
+  # Shebang of dist/index.js
+  buildInputs = [ nodejs-slim ];
+
   # remove unnecessary files
   preInstall = ''
     CI=true pnpm --ignore-scripts --prod prune
