From: "palumbou" <palumbo.u+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] catppuccin-plymouth: fix variant selection
Date: Sun, 25 May 2025 10:00:27 +0000
Message-ID: <410753.patch.d6cd99f80bc9@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/d6cd99f80bc9d2f95cd70fcd48c42b598e98135c
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package previously had an issue where it defined valid variants but did
not properly connect the validation to the derivation. This resulted in only
the default "macchiato" variant being accessible.

Fixed by replacing `lib.checkListOfEnum` with `assert lib.assertOneOf`
to properly validate and allow selection of all defined variants:
"latte", "frappe", "macchiato" and "mocha".

Tested by successfully building the package with each variant.

(cherry picked from commit d71402645d131a704aa70dc1d36bfaf2c7d11d4b)
---
 pkgs/by-name/ca/catppuccin-plymouth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-plymouth/package.nix b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
index f863353db247..1cfd20d9dcbe 100644
--- a/pkgs/by-name/ca/catppuccin-plymouth/package.nix
+++ b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
@@ -15,9 +15,9 @@ let
     "mocha"
   ];
 in
-lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
+assert lib.assertOneOf "${pname}: color variant" variant validVariants;
 
-  stdenvNoCC.mkDerivation
+stdenvNoCC.mkDerivation
   (finalAttrs: {
     inherit pname;
     version = "0-unstable-2024-10-19";
