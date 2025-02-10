From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] haskellPackages.ghc-debug-common: jailbreak
Date: Mon, 10 Feb 2025 22:10:10 +0000
Message-ID: <381006.patch.1d5bd7114de9@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/1d5bd7114de98f9381fab2bf539176a1879dbe43
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too strict bounds on bytestring.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 28f1d7993637..fca3247a972d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -307,6 +307,8 @@ self: super: {
     sha256 = "1c7knpvxr7p8c159jkyk6w29653z5yzgjjqj11130bbb8mk9qhq7";
   }) super.c2hsc;
 
+  # 2025-02-10: Too strict bounds on bytestring < 0.12
+  ghc-debug-common = doJailbreak super.ghc-debug-common;
   ghc-debug-client = doJailbreak super.ghc-debug-client;
 
   # Needs older QuickCheck version
