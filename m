From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiawatha: fix build
Date: Sat, 24 Aug 2024 11:12:56 +0000
Message-ID: <336990.patch.b5f833a31608@nixpkgs.nixlore.dev>
In-Reply-To: <336990@nixpkgs.nixlore.dev>
References: <336990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336990/commits/b5f833a3160873433bffe1b8d5cc59fc8edcd380
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/hiawatha/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
index 79797167dd21..7d62dc27e822 100644
--- a/pkgs/servers/http/hiawatha/default.nix
+++ b/pkgs/servers/http/hiawatha/default.nix
@@ -6,6 +6,7 @@
 , ninja
 , mbedtls
 , libxcrypt
+, zlib
 
 , enableCache     ? true     # Internal cache support.
 , enableIpV6      ? true
@@ -29,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake ninja ];
-  buildInputs = [ mbedtls libxcrypt ] ++ lib.optionals enableXslt [ libxslt libxml2 ];
+  buildInputs = [ mbedtls libxcrypt zlib ] ++ lib.optionals enableXslt [ libxslt libxml2 ];
 
   prePatch = ''
     substituteInPlace CMakeLists.txt --replace SETUID ""
