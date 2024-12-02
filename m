From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rav1e: use new Darwin SDK pattern
Date: Mon, 02 Dec 2024 07:25:37 +0000
Message-ID: <360999.patch.fab8f4325c05@nixpkgs.nixlore.dev>
In-Reply-To: <360999@nixpkgs.nixlore.dev>
References: <360999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360999/commits/fab8f4325c0534d7d63d46a2fafe89cee5e29e46
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rav1e/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
index 34dda9e57e3e..523b8e1de6a0 100644
--- a/pkgs/by-name/ra/rav1e/package.nix
+++ b/pkgs/by-name/ra/rav1e/package.nix
@@ -5,8 +5,6 @@
   rustPlatform,
   fetchCrate,
   cargo-c,
-  darwin,
-  libiconv,
   nasm,
   nix-update-script,
   testers,
@@ -29,11 +27,6 @@ rustPlatform.buildRustPackage rec {
     nasm
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-    darwin.apple_sdk.frameworks.Security
-  ];
-
   postPatch =
     ''
       # remove feature that requires libgit2 and is only used to print a version string
