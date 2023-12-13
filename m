From: "mangoiv" <mail@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packagse.ghc96.cborg-json remove unnecessary jailbreak
Date: Wed, 13 Dec 2023 22:23:27 +0000
Message-ID: <274078.patch.ca53524eb16c@nixpkgs.nixlore.dev>
In-Reply-To: <274078@nixpkgs.nixlore.dev>
References: <274078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274078/commits/ca53524eb16c08389557faae45ce1c8b4ab38b0a
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cborg-json 0.2.5.0 was jailbroken on ghc9.6.x due to invalid bounds,
this has been fixed upstream
---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 803e34163f9d..7fce340d5c56 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -119,7 +119,6 @@ self: super: {
   # Forbids base >= 4.18, fix proposed: https://github.com/sjakobi/newtype-generics/pull/25
   newtype-generics = jailbreakForCurrentVersion super.newtype-generics "0.6.2";
 
-  cborg-json = jailbreakForCurrentVersion super.cborg-json "0.2.5.0";
   serialise = jailbreakForCurrentVersion super.serialise "0.2.6.0";
 
   #
