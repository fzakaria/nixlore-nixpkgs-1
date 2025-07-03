From: "Vaios K" <jjacke@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clightning: add postgresql support, no-reformatted
Date: Thu, 03 Jul 2025 17:12:13 +0000
Message-ID: <422151.patch.3ce8b982f7f3@nixpkgs.nixlore.dev>
In-Reply-To: <422151@nixpkgs.nixlore.dev>
References: <422151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422151/commits/3ce8b982f7f3667c2e0bb4cc05c7059a64e4ec3e
X-GitHub-Login: jjacke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index fb8c81e800d1..918c9ef02235 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -19,6 +19,7 @@
   sqlite,
   zlib,
   jq,
+  libpq
 }:
 let
   py3 = python3.withPackages (p: [
@@ -50,6 +51,7 @@ stdenv.mkDerivation rec {
       py3
       unzip
       which
+      libpq.pg_config
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       cctools
