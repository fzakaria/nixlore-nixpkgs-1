From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-plugins: pinned to nix 2.18
Date: Thu, 19 Sep 2024 15:01:01 +0000
Message-ID: <343043.patch.a5d1eacc74a9@nixpkgs.nixlore.dev>
In-Reply-To: <343043@nixpkgs.nixlore.dev>
References: <343043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343043/commits/a5d1eacc74a9d7c3ebbb2ac6e96f62e84dc33b85
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current version is only compatible with nix 2.18.
To not have to have to jump back and forth with every nix update this is
pinned for now.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72a2be0f2dff..24267ea281e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22481,7 +22481,9 @@ with pkgs;
   ngtcp2 = callPackage ../development/libraries/ngtcp2 { inherit (darwin.apple_sdk.frameworks) CoreServices; };
   ngtcp2-gnutls = callPackage ../development/libraries/ngtcp2/gnutls.nix { };
 
-  nix-plugins = callPackage ../development/libraries/nix-plugins { };
+  nix-plugins = callPackage ../development/libraries/nix-plugins {
+    nix = nixVersions.nix_2_18;
+  };
 
   nika-fonts = callPackage ../data/fonts/nika-fonts { };
 
