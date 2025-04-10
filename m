From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cosmic-notifications: disable just check
Date: Thu, 10 Apr 2025 20:25:27 +0000
Message-ID: <397800.patch.58ab34da3400@nixpkgs.nixlore.dev>
In-Reply-To: <397800@nixpkgs.nixlore.dev>
References: <397800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397800/commits/58ab34da3400f5a91a56a57ca291b9d7a035691a
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes checkPhase work
---
 pkgs/by-name/co/cosmic-notifications/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
index 48d64818970b..c33d653ebcd7 100644
--- a/pkgs/by-name/co/cosmic-notifications/package.nix
+++ b/pkgs/by-name/co/cosmic-notifications/package.nix
@@ -35,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   dontUseJustBuild = true;
+  # Runs the default checkPhase instead
+  dontUseJustCheck = true;
 
   justFlags = [
     "--set"
