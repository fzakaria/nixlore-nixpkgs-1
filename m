From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] haskellPackages.http-semantics: restrict to < 0.3.0
Date: Fri, 25 Oct 2024 12:12:35 +0000
Message-ID: <351154.patch.7f5fafc90094@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154/commits/7f5fafc9009446a633573f48b73fdf10ff21f771
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http-semantics is a package implementing some logic common between http2
and http3. There aren't matching releases of the latter packages for
http-semantics == 0.3.* yet.
---
 .../configuration-hackage2nix/main.yaml        |  3 ++-
 .../haskell-modules/hackage-packages.nix       | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 960d784c07df..bc205e2b2f9b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -36,7 +36,8 @@ default-package-overrides:
   - hnix-store-remote < 0.7
   # 2024-09-12: match xmonad 0.17.* from Stackage LTS
   - xmonad-contrib < 0.18.1
-
+  # 2024-11-01: no release version of http2/3 supports http-semantics >= 0.3.0 at the moment
+  - http-semantics < 0.3.0
 
 extra-packages:
   - Cabal == 3.2.*                      # Used for packages needing newer Cabal on ghc 8.6 and 8.8
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e424c08e3a2e..8299160e7373 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -167780,6 +167780,23 @@ self: {
      }) {};
 
   "http-semantics" = callPackage
+    ({ mkDerivation, array, base, bytestring, case-insensitive
+     , http-types, network, network-byte-order, time-manager
+     , utf8-string
+     }:
+     mkDerivation {
+       pname = "http-semantics";
+       version = "0.2.1";
+       sha256 = "1nzxqrlxmkld86msmdp1zaqvsw3jbbj63n7r0bpgmyq7nnxqxiks";
+       libraryHaskellDepends = [
+         array base bytestring case-insensitive http-types network
+         network-byte-order time-manager utf8-string
+       ];
+       description = "HTTP senmatics libarry";
+       license = lib.licenses.bsd3;
+     }) {};
+
+  "http-semantics_0_3_0" = callPackage
     ({ mkDerivation, array, base, bytestring, case-insensitive
      , http-types, network, network-byte-order, time-manager
      , utf8-string
@@ -167794,6 +167811,7 @@ self: {
        ];
        description = "HTTP senmatics libarry";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "http-server" = callPackage
