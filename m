From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openmpi: run postInstall only on Linux
Date: Wed, 07 Aug 2024 11:59:56 +0000
Message-ID: <332983.patch.f902f429ef76@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983/commits/f902f429ef7600606e36a773ee68f0383084b0ec
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 4af4c475ea62..ce0d03cc30ea 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -193,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
         ];
         part2 = builtins.attrNames wrapperDataSubstitutions;
       };
-    in
+    in lib.optionalString stdenv.isLinux
     ''
       find $out/lib/ -name "*.la" -exec rm -f \{} \;
 
