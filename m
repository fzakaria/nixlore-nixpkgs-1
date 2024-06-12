From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libdevil: Drop CVE patch
Date: Wed, 12 Jun 2024 12:35:16 +0000
Message-ID: <319312.patch.eb510a1bde53@nixpkgs.nixlore.dev>
In-Reply-To: <319312@nixpkgs.nixlore.dev>
References: <319312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319312/commits/eb510a1bde539c44071b7987185cc4762ebe01f6
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop 03_CVE-2009-3994.diff patch, it has been merged upstream.
---
 pkgs/development/libraries/libdevil/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
index ffe79e2b816a..94b4813e12eb 100644
--- a/pkgs/development/libraries/libdevil/default.nix
+++ b/pkgs/development/libraries/libdevil/default.nix
@@ -45,10 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   patches = [
-    (fetchurl {
-        url = "https://sources.debian.org/data/main/d/devil/1.7.8-10/debian/patches/03_CVE-2009-3994.diff";
-        sha256 = "0qkx2qfv02igbrmsn6z5a3lbrbwjfh3rb0c2sj54wy0j1f775hbc";
-    })
     ./ftbfs-libpng15.patch
     ./il_endian.h.patch
   ];
