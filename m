From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] protobuf_28: fix cross compilation by only building tests when necessary
Date: Sat, 21 Sep 2024 04:28:31 +0000
Message-ID: <343421.patch.8e9a6862d735@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421/commits/8e9a6862d73568a7de5c7a87b32bba22610fdf00
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/protobuf/generic.nix            | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 4c03454c432c..459f54b2457a 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -76,18 +76,20 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals enableShared [
     "-Dprotobuf_BUILD_SHARED_LIBS=ON"
   ]
-  # Tests fail to build on 32-bit platforms; fixed in 22.x
-  # https://github.com/protocolbuffers/protobuf/issues/10418
-  ++ lib.optionals (stdenv.hostPlatform.is32bit && lib.versionOlder version "22") [
+  ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
     "-Dprotobuf_BUILD_TESTS=OFF"
   ];
 
-  # FIXME: investigate.  24.x and 23.x have different errors.
-  # At least some of it is not reproduced on some other machine; example:
-  # https://hydra.nixos.org/build/235677717/nixlog/4/tail
-  # Also AnyTest.TestPackFromSerializationExceedsSizeLimit fails on 32-bit platforms
-  # https://github.com/protocolbuffers/protobuf/issues/8460
-  doCheck = !(stdenv.hostPlatform.isDarwin && lib.versionAtLeast version "23") && !stdenv.hostPlatform.is32bit;
+  doCheck =
+    # FIXME: investigate.  24.x and 23.x have different errors.
+    # At least some of it is not reproduced on some other machine; example:
+    # https://hydra.nixos.org/build/235677717/nixlog/4/tail
+    !(stdenv.hostPlatform.isDarwin && lib.versionAtLeast version "23")
+    # Tests fail to build on 32-bit platforms; fixed in 22.x
+    # https://github.com/protocolbuffers/protobuf/issues/10418
+    # Also AnyTest.TestPackFromSerializationExceedsSizeLimit fails on 32-bit platforms
+    # https://github.com/protocolbuffers/protobuf/issues/8460
+    && !stdenv.hostPlatform.is32bit;
 
   passthru = {
     tests = {
