From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocksdb: fix build of versions < 8
Date: Sat, 25 Nov 2023 11:29:05 +0000
Message-ID: <269856.patch.11e39b43a077@nixpkgs.nixlore.dev>
In-Reply-To: <269856@nixpkgs.nixlore.dev>
References: <269856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269856/commits/11e39b43a0772cc4ead0101646e8fd4fd78f32ea
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a code that triggers "unused-but-set-variable" warning
(in versions 7.x and 6.x) which is promoted to error.
There is another code that triggers "deprecated-copy" warning
(in versions 6.x).
This change prevents this promotion, so older versions of rocksdb
build successfully again.
---
 pkgs/development/libraries/rocksdb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index f33f90830887..c25a349ba32d 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals stdenv.cc.isClang [
     "-Wno-error=unused-private-field"
     "-faligned-allocation"
+  ] ++ lib.optionals (lib.versionOlder finalAttrs.version "8") [
+    "-Wno-error=unused-but-set-variable"
+  ] ++ lib.optionals (lib.versionOlder finalAttrs.version "7") [
+    "-Wno-error=deprecated-copy"
   ]);
 
   cmakeFlags = [
