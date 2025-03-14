From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lug-helper: Update `XDG_DATA_DIRS` to include the package path
Date: Fri, 14 Mar 2025 03:51:43 +0000
Message-ID: <389719.patch.391f273564c0@nixpkgs.nixlore.dev>
In-Reply-To: <389719@nixpkgs.nixlore.dev>
References: <389719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389719/commits/391f273564c090d23d54b227b9311bbf6999e5c2
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lug-helper/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
index ab724cd1ef42..5e0e8dc152b4 100644
--- a/pkgs/by-name/lu/lug-helper/package.nix
+++ b/pkgs/by-name/lu/lug-helper/package.nix
@@ -62,7 +62,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           unzip
           libnotify
         ]
-      }
+      } \
+      --prefix XDG_DATA_DIRS : "$out"
 
   '';
   passthru.updateScript = nix-update-script { };
