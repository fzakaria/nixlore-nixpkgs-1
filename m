From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] root: drop `apple-sdk.privateFrameworksHook`
Date: Sun, 26 Jan 2025 23:52:31 +0000
Message-ID: <377168.patch.5c1da6ca61f0@nixpkgs.nixlore.dev>
In-Reply-To: <377168@nixpkgs.nixlore.dev>
References: <377168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377168/commits/5c1da6ca61f0a4af15ad25535861d76871d39232
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn’t required. The build system sets up the necessary path
and they have their own reverse‐engineered declarations.
---
 pkgs/by-name/ro/root/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index a1948927f76a..9e0c6e063f7c 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -6,7 +6,6 @@
   fetchurl,
   makeWrapper,
   writeText,
-  apple-sdk,
   cmake,
   coreutils,
   git,
@@ -115,7 +114,6 @@ stdenv.mkDerivation rec {
       zlib
       zstd
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk.privateFrameworksHook ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libX11
       libXpm
