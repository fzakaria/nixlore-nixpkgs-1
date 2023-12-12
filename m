From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/48] Directly fetch "proper" `double-conversion` from GitHub
Date: Tue, 12 Dec 2023 04:42:37 +0000
Message-ID: <273710.patch.7e7812ce6f65@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/7e7812ce6f656a0a870deea56f7a2eed8215db9a
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.8.x.nix               | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index ad089d43abcd..d6211f854d1d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -72,14 +72,6 @@ self: super: {
   tagged = super.tagged_0_8_8;
   th-abstraction = super.th-abstraction_0_6_0_0;
 
-  double-conversion = overrideCabal (drv: {
-    patches = [(pkgs.fetchpatch {
-      url = "https://github.com/haskell/double-conversion/commit/d480fb057c5387251b8cfdeb3666b24087811219.patch";
-      sha256 = "0b25l9lac0iici5sqa03xsn6hdw9kr2zh045i1s394xrabksgd60";
-    })];
-    patchFlags = [ "--binary" ];
-  }) super.double-conversion;
-
   ChasingBottoms = dontCheck (doJailbreak super.ChasingBottoms); # base >=4.2 && <4.19
 
   # https://github.com/obsidiansystems/commutative-semigroups/issues/13
@@ -87,6 +79,17 @@ self: super: {
 
   dates = doJailbreak super.dates; # base >=4.9 && <4.16
 
+  double-conversion = overrideCabal (drv: {
+    src = pkgs.fetchFromGitHub {
+      owner = "haskell";
+      repo = "double-conversion";
+      rev = "d480fb057c5387251b8cfdeb3666b24087811219";
+      sha256 = "1f2q5p9nh4ccyrkc2fx6xjiq8v15i6myf01ajcw541dqc8z5aiw0";
+    };
+    editedCabalFile = null;
+    license = lib.licenses.bsd2;
+  }) super.double-conversion;
+
   generic-lens-core = doJailbreak super.generic-lens-core; # text >= 1.2 && < 1.3 || >= 2.0 && < 2.1
 
   # https://github.com/maoe/ghc-trace-events/issues/12
