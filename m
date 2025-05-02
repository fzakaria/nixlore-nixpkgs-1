From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] npins: 0.3.0 -> 0.3.1
Date: Fri, 02 May 2025 15:56:04 +0000
Message-ID: <403659.patch.259f125a6ed1@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/259f125a6ed197bf746ee8bf77ef2ee4c84c6163
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[changelog](https://github.com/andir/npins/blob/master/CHANGELOG.md#031)
---
 pkgs/by-name/np/npins/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index db9340044293..dcd8873cc384 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -19,17 +19,23 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "npins";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "andir";
     repo = "npins";
     tag = version;
-    sha256 = "sha256-nTm6IqCHNFQLU7WR7dJRP7ktBctpE/O2LHbUV25roJA=";
+    sha256 = "sha256-PPk9Ve1pM3X7NfGeGb8Jiq4YDEwAjErP4xzGwLaakTU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-HnX7dkWLxa3DARXG8y9OVBRwvwgxwRIs4mWK3VNblG0=";
+  cargoHash = "sha256-YRW2TqbctuGC2M6euR4bb0m9a19m8WQVvWucRMpzkQE=";
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "clap"
+    "crossterm"
+    "env_logger"
+  ];
 
   nativeBuildInputs = [ makeWrapper ];
 
