From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yara: remove unused dependency to pcre
Date: Tue, 11 Mar 2025 21:07:22 +0000
Message-ID: <389090.patch.250eaf4020b7@nixpkgs.nixlore.dev>
In-Reply-To: <389090@nixpkgs.nixlore.dev>
References: <389090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389090/commits/250eaf4020b70299a4b88f1f267dfbc9f345d398
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

YARA does not need it since YARA 2, it has its own engine.
---
 pkgs/by-name/ya/yara/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ya/yara/package.nix b/pkgs/by-name/ya/yara/package.nix
index bd6108e8da5d..34574c744c14 100644
--- a/pkgs/by-name/ya/yara/package.nix
+++ b/pkgs/by-name/ya/yara/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  pcre,
   pkg-config,
   protobufc,
   withCrypto ? true,
@@ -36,7 +35,6 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
-      pcre
       protobufc
     ]
     ++ lib.optionals withCrypto [ openssl ]
