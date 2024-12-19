From: "Ovyerus" <ovy@ovyerus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garage: 1.0 and 0.9 is no longer broken on Darwin
Date: Thu, 19 Dec 2024 00:07:16 +0000
Message-ID: <366373.patch.75bc9487e45f@nixpkgs.nixlore.dev>
In-Reply-To: <366373@nixpkgs.nixlore.dev>
References: <366373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366373/commits/75bc9487e45fbfc23ab6caf95dadde2ecca03d91
X-GitHub-Login: Ovyerus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.8 failed build, but due to type mismatches within code, not a linker error like the others used to.
---
 pkgs/tools/filesystems/garage/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index d21d509e2416..2a7e4d5e5710 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -129,14 +129,12 @@ rec {
     hash = "sha256-2ZaxenwaVGYYUjUJaGgnGpZNQprQV9+Jns2sXM6cowk=";
     cargoHash = "sha256-ittesFz1GUGipQecsmMA+GEaVoUY+C9DtEvsO0HFNCc=";
     cargoPatches = [ ./update-time.patch ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 
   garage_1_1_0 = generic {
     version = "1.1.0";
     hash = "sha256-ysf/GYR39trXTPRdw8uB6E4YDp4nAR8dbU9k9rQTxz0=";
     cargoHash = "sha256-SkDr/e9YZ3raTGucaiv/RV2zF9tEDIeqZeri6Xk3xEU=";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 
   garage_0_8 = garage_0_8_7;
