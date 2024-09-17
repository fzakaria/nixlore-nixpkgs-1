From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: fixes creation of vendor directory so that package works properly
Date: Tue, 17 Sep 2024 14:17:11 +0000
Message-ID: <342556.patch.d6b3c6e4dc12@nixpkgs.nixlore.dev>
In-Reply-To: <342556@nixpkgs.nixlore.dev>
References: <342556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342556/commits/d6b3c6e4dc1223e36633b7a70e7ccfc65d8a3121
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefly-iii/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index b84ec2044032..960b0cd5e5f0 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -75,6 +75,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  env.COMPOSER_MIRROR_PATH_REPOS = "1";
+
   postInstall = ''
     mv $out/share/php/firefly-iii/* $out/
     rm -R $out/share $out/storage $out/bootstrap/cache $out/node_modules
