From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] ceph: sync with master
Date: Wed, 26 Mar 2025 21:10:02 +0000
Message-ID: <393510.patch.df767808cce5@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/df767808cce5237b15c4cb70b58ad4b1fe7cec14
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise changes will keep causing merge conflicts.
Given that the master branch was already tested on 24.11 in the original PR it should be fine.

Includes partials from:

- cace2b6eae83f813290074bc572ade8dff09c4fe
- 5aba99242eb2ca90cdc4eea40d61ad9157e5913c

Explicitly not picked was c314e80587f9617258be0225497473fbdcc34ae4 since the *trustme* version is still present in 24.11.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/tools/filesystems/ceph/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 0b019dabdcd1..0a6a857718dd 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -242,11 +242,11 @@ let
             hash = "sha256-J9N1kDrIJhz+QEf2cJ0W99GNObHskqr3KvmJVSplDr0=";
           };
           cargoRoot = "src/_bcrypt";
-          cargoDeps = rustPlatform.fetchCargoTarball {
+          cargoDeps = rustPlatform.fetchCargoVendor {
             inherit src;
             sourceRoot = "${pname}-${version}/${cargoRoot}";
             name = "${pname}-${version}";
-            hash = "sha256-lDWX69YENZFMu7pyBmavUZaalGvFqbHSHfkwkzmDQaY=";
+            hash = "sha256-8PyCgh/rUO8uynzGdgylAsb5k55dP9fCnf40UOTCR/M=";
           };
         });
 
@@ -522,7 +522,7 @@ rec {
       #          |       ^~~~~~~~~~~~~~~~~~
       # Looks like `close()` is somehow not included.
       # But the relevant code is already removed in `open-telemetry` 1.10: https://github.com/open-telemetry/opentelemetry-cpp/pull/2031
-      # So it's proably not worth trying to fix that for this Ceph version,
+      # So it's probably not worth trying to fix that for this Ceph version,
       # and instead just disable Ceph's Jaeger support.
       "-DWITH_JAEGER:BOOL=OFF"
       "-DWITH_TESTS:BOOL=OFF"
