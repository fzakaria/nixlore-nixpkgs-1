From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openmpi: apply nixfmt
Date: Wed, 07 Aug 2024 11:59:57 +0000
Message-ID: <332983.patch.c5a289bc24e4@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983/commits/c5a289bc24e4599f72f243a153bc5f3a2a0d9b9e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index ce0d03cc30ea..46a92272889f 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -193,8 +193,8 @@ stdenv.mkDerivation (finalAttrs: {
         ];
         part2 = builtins.attrNames wrapperDataSubstitutions;
       };
-    in lib.optionalString stdenv.isLinux
-    ''
+    in
+    lib.optionalString stdenv.isLinux ''
       find $out/lib/ -name "*.la" -exec rm -f \{} \;
 
       # The main wrapper that all the rest of the commonly used binaries are
