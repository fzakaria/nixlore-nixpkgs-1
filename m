From: "Connor Baker" <connorbaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: use stdenv shared library extension when creating p11-kit symlink
Date: Tue, 04 Feb 2025 04:41:44 +0000
Message-ID: <379263.patch.b7c6efe37af4@nixpkgs.nixlore.dev>
In-Reply-To: <379263@nixpkgs.nixlore.dev>
References: <379263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379263/commits/b7c6efe37af4fcc3eb237528c0477225d2d795d3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we get a broken symlink on darwin:
https://hydra.nixos.org/build/287026264/nixlog/4/tail
---
 pkgs/development/libraries/nss/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index 31743ae5f9d1..2aaf6600dcda 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -175,7 +175,7 @@ stdenv.mkDerivation rec {
 
   postInstall = lib.optionalString useP11kit ''
     # Replace built-in trust with p11-kit connection
-    ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust.so $out/lib/libnssckbi.so
+    ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libnssckbi${stdenv.hostPlatform.extensions.sharedLibrary}
   '';
 
   postFixup =
