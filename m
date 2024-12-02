From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protobuf: enable tests on darwin
Date: Mon, 02 Dec 2024 17:50:06 +0000
Message-ID: <361164.patch.7d7d58bd3e30@nixpkgs.nixlore.dev>
In-Reply-To: <361164@nixpkgs.nixlore.dev>
References: <361164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361164/commits/7d7d58bd3e304cd3c3d895c87c964efef9ef8447
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 89d86bd2b20d..f8cfa4daff03 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -85,15 +85,11 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   doCheck =
-    # FIXME: investigate.  24.x and 23.x have different errors.
-    # At least some of it is not reproduced on some other machine; example:
-    # https://hydra.nixos.org/build/235677717/nixlog/4/tail
-    !(stdenv.hostPlatform.isDarwin && lib.versionAtLeast version "23")
     # Tests fail to build on 32-bit platforms; fixed in 22.x
     # https://github.com/protocolbuffers/protobuf/issues/10418
     # Also AnyTest.TestPackFromSerializationExceedsSizeLimit fails on 32-bit platforms
     # https://github.com/protocolbuffers/protobuf/issues/8460
-    && !stdenv.hostPlatform.is32bit;
+    !stdenv.hostPlatform.is32bit;
 
   nativeInstallCheckInputs = [
     versionCheckHook
