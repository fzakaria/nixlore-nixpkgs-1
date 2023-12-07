From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-toolsai.jupyter: patch to avoid writing to read-only store
Date: Thu, 07 Dec 2023 01:49:53 +0000
Message-ID: <272584.patch.1fcce5b7751e@nixpkgs.nixlore.dev>
In-Reply-To: <272584@nixpkgs.nixlore.dev>
References: <272584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272584/commits/1fcce5b7751ec1ba6706ef6b65789553dad01c19
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef3e2dff0baf163fa770ba61dc731b4923ec4c05)
---
 .../editors/vscode/extensions/ms-toolsai.jupyter/default.nix   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix b/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
index ef1a5a4d49ec..9d157bb7b2e0 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
@@ -28,6 +28,9 @@ vscode-utils.buildVscodeMarketplaceExtension {
     EOF
     }
     jq "$(print_jq_query)" ./package.json | sponge ./package.json
+    # Add a link from temp to /tmp so that the extension gets a writable
+    # directory to write to.
+    ln -s /tmp temp
   '';
 
   meta = {
