From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] defuddle: restrict update script to version tags
Date: Fri, 11 Dec 2026 17:31:30 +0000
Message-ID: <600921.patch.09b598bb88af@nixpkgs.nixlore.dev>
In-Reply-To: <600921@nixpkgs.nixlore.dev>
References: <600921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600921/commits/09b598bb88af700a64bd1e3fdd1a762cacc41ab6
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The website-only release tagged untagged-a48a23dbc4e902c144b3 sorts
above 0.19.13 in nix-update's version comparison, so the bot picked it.

Assisted-by: OpenCode:deepseek-v4.1-flash
---
 pkgs/by-name/de/defuddle/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/defuddle/package.nix b/pkgs/by-name/de/defuddle/package.nix
index ee15ed766dea..1019db8116f0 100644
--- a/pkgs/by-name/de/defuddle/package.nix
+++ b/pkgs/by-name/de/defuddle/package.nix
@@ -18,7 +18,9 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-Tr1GasXqqUEPMt6+fUjBatzymuaVjK49tsCw/ivtXCY=";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^([0-9.]+)$" ];
+  };
 
   __structuredAttrs = true;
 
