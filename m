From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] nuraft: pin to asio_1_32_0
Date: Fri, 06 Jun 2025 09:54:20 +0000
Message-ID: <414478.patch.60ef31e39d5d@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/60ef31e39d5d05850adbaf231ca1865e3b1bce5f
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuraft/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nuraft/package.nix b/pkgs/by-name/nu/nuraft/package.nix
index 1176313a2805..d32e01202816 100644
--- a/pkgs/by-name/nu/nuraft/package.nix
+++ b/pkgs/by-name/nu/nuraft/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   boost,
-  asio,
+  asio_1_32_0,
   openssl,
   zlib,
 }:
@@ -34,7 +34,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     boost
-    asio
+    # Depends on io_service
+    asio_1_32_0
     openssl
     zlib
   ];
