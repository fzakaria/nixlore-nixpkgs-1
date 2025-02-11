From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/49] haskellPackages.nothunks: enable tests
Date: Tue, 11 Feb 2025 20:13:42 +0000
Message-ID: <381264.patch.a6ed84dc72f5@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/a6ed84dc72f54ff7b389d91fc11fd8a3b5b39da2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue resolved, but by now hedgehog is too strict. This one is
possible to jailbreak, though.
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 89006392a5ad..09e2a0abcffe 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1880,9 +1880,8 @@ self: super: {
   # Missing test files in 1.8.1.0, fixed in 1.8.1.1
   sequence-formats = dontCheck super.sequence-formats;
 
-  # Test suite has overly strict bounds on tasty, jailbreaking fails.
-  # https://github.com/input-output-hk/nothunks/issues/9
-  nothunks = dontCheck super.nothunks;
+  # 2025-02-11: Too strict bounds on hedgehog < 1.5
+  nothunks = doJailbreak super.nothunks;
 
   # Allow building with older versions of http-client.
   http-client-restricted = doJailbreak super.http-client-restricted;
