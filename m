From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hiredis-vip: fix build on gcc-14
Date: Sat, 22 Feb 2025 13:58:44 +0000
Message-ID: <384251.patch.723dacf0d671@nixpkgs.nixlore.dev>
In-Reply-To: <384251@nixpkgs.nixlore.dev>
References: <384251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384251/commits/723dacf0d67179f4c3e9840eabcd7899dfcc8c7b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiredis-vip/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hi/hiredis-vip/package.nix b/pkgs/by-name/hi/hiredis-vip/package.nix
index 727f8ca3beb6..955abd4398e2 100644
--- a/pkgs/by-name/hi/hiredis-vip/package.nix
+++ b/pkgs/by-name/hi/hiredis-vip/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  # Function are declared after they are used in the file, this is error since gcc-14.
+  #   command.c:1668:9: error: implicit declaration of function 'free' [-Wimplicit-function-declaration]
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   meta = {
     description = "C client library for the Redis database";
     homepage = "https://github.com/vipshop/hiredis-vip";
