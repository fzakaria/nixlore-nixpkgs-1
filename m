From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lbreakout2: disable sdltest on darwin
Date: Tue, 12 Nov 2024 01:18:24 +0000
Message-ID: <355317.patch.8dd10011393f@nixpkgs.nixlore.dev>
In-Reply-To: <355317@nixpkgs.nixlore.dev>
References: <355317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355317/commits/8dd10011393f74d800ad3d3dd536f89e21dc5007
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gets stuck during configure run.
---
 pkgs/by-name/lb/lbreakout2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lb/lbreakout2/package.nix b/pkgs/by-name/lb/lbreakout2/package.nix
index bd88ac2a21f2..980cfee4e118 100644
--- a/pkgs/by-name/lb/lbreakout2/package.nix
+++ b/pkgs/by-name/lb/lbreakout2/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  configureFlags = [
+    (lib.enableFeature (!stdenv.hostPlatform.isDarwin) "sdltest")
+  ];
+
   buildInputs = [
     SDL
     SDL_mixer
