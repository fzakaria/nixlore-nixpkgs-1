From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php8{1-4}Extensions.rrd: fix compilation with gcc 14
Date: Sun, 26 Jan 2025 21:15:15 +0000
Message-ID: <377123.patch.1a9f9d9b54a3@nixpkgs.nixlore.dev>
In-Reply-To: <377123@nixpkgs.nixlore.dev>
References: <377123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377123/commits/1a9f9d9b54a3a2a6d8cdd5ea8672b6507b51235b
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/rrd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/php-packages/rrd/default.nix b/pkgs/development/php-packages/rrd/default.nix
index 4b5aa83a09ab..8bcaeadd5085 100644
--- a/pkgs/development/php-packages/rrd/default.nix
+++ b/pkgs/development/php-packages/rrd/default.nix
@@ -19,6 +19,10 @@ buildPecl {
     pkg-config
   ];
 
+  # Fix GCC 14 build.
+  # from incompatible pointer type [-Wincompatible-pointer-types
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   meta = {
     description = "PHP bindings to RRD tool system";
     license = lib.licenses.bsd0;
