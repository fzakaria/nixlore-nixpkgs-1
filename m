From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/48] Try building `double-conversion` that specifies `cxx-sources` instead of `c-sources`
Date: Tue, 12 Dec 2023 04:42:33 +0000
Message-ID: <273710.patch.11f4b5e5841c@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/11f4b5e5841cc0400391e9a00bdb310438dc829e
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the build fails with error `/nix/store/vpnp0c420cjmx82g05jq3nm5skdrblvk-cctools-binutils-darwin-16.0.6-973.0.1/bin/ar: error: dist/build/cbits/hs-double-conversion-embed.o: No such file or directory` on `aarch64-darwin`; let's pray this fixes it!
---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index c2da685a8385..bdbb4eeaab2d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -72,6 +72,11 @@ self: super: {
   tagged = super.tagged_0_8_8;
   th-abstraction = super.th-abstraction_0_6_0_0;
 
+  double-conversion = appendPatch (pkgs.fetchPatch {
+    url = "https://github.com/haskell/double-conversion/commit/d480fb057c5387251b8cfdeb3666b24087811219.patch";
+    sha256 = "0b25l9lac0iici5sqa03xsn6hdw9kr2zh045i1s394xrabksgd60";
+  }) (super.double-conversion);
+
   ChasingBottoms = dontCheck (doJailbreak super.ChasingBottoms); # base >=4.2 && <4.19
 
   # https://github.com/obsidiansystems/commutative-semigroups/issues/13
