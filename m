From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bruno: use simpler update script
Date: Thu, 07 Nov 2024 22:21:00 +0000
Message-ID: <354339.patch.9054e5a129fe@nixpkgs.nixlore.dev>
In-Reply-To: <354339@nixpkgs.nixlore.dev>
References: <354339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354339/commits/9054e5a129fe140459fb0d142257b73bccdedfcc
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/br/bruno/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 5fab6f71d493..8138bc2c2f2e 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  nix-update-script,
+  gitUpdater,
   electron,
   writeShellScriptBin,
   makeWrapper,
@@ -164,7 +164,7 @@ buildNpmPackage' rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = with lib; {
     description = "Open-source IDE For exploring and testing APIs";
