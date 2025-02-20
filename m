From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] quictls: fix openssl patch paths for 3.4
Date: Thu, 20 Feb 2025 03:45:40 +0000
Message-ID: <383547.patch.7a64edd4dfaf@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/7a64edd4dfaf3583f7e5621fc4679a157f768444
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix paths related to OpenSSL 3.4.x patches.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/quictls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
index 63ddc6313d6a..a36d230fcbbc 100644
--- a/pkgs/development/libraries/quictls/default.nix
+++ b/pkgs/development/libraries/quictls/default.nix
@@ -32,8 +32,8 @@ stdenv.mkDerivation rec {
     ../openssl/3.0/openssl-disable-kernel-detection.patch
 
     (if stdenv.hostPlatform.isDarwin
-    then ../openssl/3.3/use-etc-ssl-certs-darwin.patch
-    else ../openssl/3.3/use-etc-ssl-certs.patch)
+    then ../openssl/3.4/use-etc-ssl-certs-darwin.patch
+    else ../openssl/3.4/use-etc-ssl-certs.patch)
   ];
 
   postPatch = ''
