From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-doc: pin to older nix version
Date: Sat, 17 Aug 2024 18:45:29 +0000
Message-ID: <335434.patch.15d639f25a6d@nixpkgs.nixlore.dev>
In-Reply-To: <335434@nixpkgs.nixlore.dev>
References: <335434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335434/commits/15d639f25a6dda5fa4602b49deff08af9a7ee98e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-doc's plugin doesn't build with the latest nix version.
And it's unclear to me if nix-doc + nix 2.24 works without.
---
 pkgs/tools/package-management/nix-doc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
index 53b05bccf349..2258fa93172c 100644
--- a/pkgs/tools/package-management/nix-doc/default.nix
+++ b/pkgs/tools/package-management/nix-doc/default.nix
@@ -3,7 +3,7 @@
 , rustPlatform
 , fetchFromGitHub
 , boost
-, nix
+, nixVersions
 , pkg-config
 # Whether to build the nix-doc plugin for Nix
 , withPlugin ? true
@@ -24,9 +24,9 @@ rustPlatform.buildRustPackage rec {
   };
 
   doCheck = true;
-  buildInputs = lib.optionals withPlugin [ boost nix ];
+  buildInputs = lib.optionals withPlugin [ boost nixVersions.nix_2_18 ];
 
-  nativeBuildInputs = lib.optionals withPlugin [ pkg-config nix ];
+  nativeBuildInputs = lib.optionals withPlugin [ pkg-config nixVersions.nix_2_18 ];
 
   cargoBuildFlags = packageFlags;
   cargoTestFlags = packageFlags;
