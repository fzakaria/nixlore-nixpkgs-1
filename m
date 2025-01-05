From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] haskell.packages.ghc98.semaphore-compat: mark as core package
Date: Sun, 05 Jan 2025 17:20:13 +0000
Message-ID: <371195.patch.acbe53529d4f@nixpkgs.nixlore.dev>
In-Reply-To: <371195@nixpkgs.nixlore.dev>
References: <371195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371195/commits/acbe53529d4feaaa8e1df3c363a256ea7e567fdd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an oversight when first adding GHC 9.8.1 which went unnoticed
because the package set contained semaphore-compat thanks to GHC 9.6 not
having it. Also, semaphore-compat is probably reinstallable.
---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 781235148c7d..74b728323426 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -40,6 +40,7 @@ self: super: {
   process = null;
   rts = null;
   stm = null;
+  semaphore-compat = null;
   system-cxx-std-lib = null;
   template-haskell = null;
   # GHC only builds terminfo if it is a native compiler
