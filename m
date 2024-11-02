From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] music-player: remove nested `with lib;` in meta
Date: Sat, 02 Nov 2024 16:54:24 +0000
Message-ID: <353170.patch.6ee0f3669d0c@nixpkgs.nixlore.dev>
In-Reply-To: <353170@nixpkgs.nixlore.dev>
References: <353170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353170/commits/6ee0f3669d0cf572cb0859119657f1a8c0c0b323
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/mu/music-player/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-player/package.nix b/pkgs/by-name/mu/music-player/package.nix
index 2f2a54d36fca..25d8ccb797b5 100644
--- a/pkgs/by-name/mu/music-player/package.nix
+++ b/pkgs/by-name/mu/music-player/package.nix
@@ -40,11 +40,11 @@ rustPlatform.buildRustPackage rec {
       darwin.apple_sdk.frameworks.AudioUnit
     ];
 
-  meta = with lib; {
+  meta = {
     description = "Extensible music player daemon written in Rust";
     homepage = "https://github.com/tsirysndr/music-player";
     changelog = "https://github.com/tsirysndr/music-player/releases/tag/v${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "music-player";
   };
