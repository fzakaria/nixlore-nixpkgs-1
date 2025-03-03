From: "EmanuelM153" <134736553+EmanuelM153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/el/eliza/package.nix
Date: Mon, 03 Mar 2025 20:57:42 +0000
Message-ID: <386830.patch.8cb478950261@nixpkgs.nixlore.dev>
In-Reply-To: <386830@nixpkgs.nixlore.dev>
References: <386830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386830/commits/8cb4789502610871840016d34579698c7f09b0d4
X-GitHub-Login: EmanuelM153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use install to automatically create the installation directory

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/el/eliza/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index 58cf2a678cef..b241cbe1de63 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -32,8 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    install -m555 ./eliza $out/bin
+    install -Dm544 ./eliza $out/bin/eliza
     runHook postInstall
   '';
 
