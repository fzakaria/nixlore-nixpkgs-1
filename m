From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/48] `hspec-api` is not broken when using 2.11.7 (w/ `hspec`)
Date: Tue, 12 Dec 2023 04:42:54 +0000
Message-ID: <273710.patch.bbe801268a7e@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/bbe801268a7e6ed6a63d22af8ec1dbdd489b6a10
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 7736a0af6d41..509c52a3321f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -130,6 +130,9 @@ self: super: {
 
   hpc-coveralls = doJailbreak super.hpc-coveralls; # https://github.com/guillaume-nargeot/hpc-coveralls/issues/82
 
+  # Because we're using hspec-core-2.11.7 :)
+  hspec-api = unmarkBroken super.hspec-api;
+
   hw-fingertree = doJailbreak super.hw-fingertree; # deepseq >=1.4 && <1.5
   hw-fingertree-strict = doJailbreak super.hw-fingertree-strict; # deepseq >=1.4 && <1.5
   hw-prim = doJailbreak super.hw-prim; # ghc-prim >=0.5 && <0.11
