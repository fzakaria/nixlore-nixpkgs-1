From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/48] Use `patchFlags` to avoid conflicting line-endings
Date: Tue, 12 Dec 2023 04:42:36 +0000
Message-ID: <273710.patch.d440e596f744@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/d440e596f744a3ae56d902cf475a694d4848a90d
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.8.x.nix       | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 386f1c7b9925..ad089d43abcd 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -72,10 +72,13 @@ self: super: {
   tagged = super.tagged_0_8_8;
   th-abstraction = super.th-abstraction_0_6_0_0;
 
-  double-conversion = appendPatch (pkgs.fetchpatch {
-    url = "https://github.com/haskell/double-conversion/commit/d480fb057c5387251b8cfdeb3666b24087811219.patch";
-    sha256 = "0b25l9lac0iici5sqa03xsn6hdw9kr2zh045i1s394xrabksgd60";
-  }) (super.double-conversion);
+  double-conversion = overrideCabal (drv: {
+    patches = [(pkgs.fetchpatch {
+      url = "https://github.com/haskell/double-conversion/commit/d480fb057c5387251b8cfdeb3666b24087811219.patch";
+      sha256 = "0b25l9lac0iici5sqa03xsn6hdw9kr2zh045i1s394xrabksgd60";
+    })];
+    patchFlags = [ "--binary" ];
+  }) super.double-conversion;
 
   ChasingBottoms = dontCheck (doJailbreak super.ChasingBottoms); # base >=4.2 && <4.19
 
