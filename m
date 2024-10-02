From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] edk2: use openssl_3 for now
Date: Wed, 02 Oct 2024 18:59:36 +0000
Message-ID: <345998.patch.67a41b1263e1@nixpkgs.nixlore.dev>
In-Reply-To: <345998@nixpkgs.nixlore.dev>
References: <345998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345998/commits/67a41b1263e1037805fc9fe3af5d2eb73a631630
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/ed/edk2/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index b4919f27efb0..e986e42bd47a 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -63,16 +63,18 @@ edk2 = stdenv.mkDerivation {
       })
     ];
 
+    # EDK2 is currently working on OpenSSL 3.3.x support. Use buildpackages.openssl again,
+    # when "https://github.com/tianocore/edk2/pull/6167" is merged.
     postPatch = ''
       # We don't want EDK2 to keep track of OpenSSL, they're frankly bad at it.
       rm -r CryptoPkg/Library/OpensslLib/openssl
       mkdir -p CryptoPkg/Library/OpensslLib/openssl
       (
       cd CryptoPkg/Library/OpensslLib/openssl
-      tar --strip-components=1 -xf ${buildPackages.openssl.src}
+      tar --strip-components=1 -xf ${buildPackages.openssl_3.src}
 
       # Apply OpenSSL patches.
-      ${lib.pipe buildPackages.openssl.patches [
+      ${lib.pipe buildPackages.openssl_3.patches [
         (builtins.filter (
           patch:
           !builtins.elem (baseNameOf patch) [
