From: "Pim Snel" <post@pimsnel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sc-im: fix aligning selection of cells cause crash
Date: Fri, 16 Aug 2024 14:44:13 +0000
Message-ID: <335133.patch.55a2b3eb0c01@nixpkgs.nixlore.dev>
In-Reply-To: <335133@nixpkgs.nixlore.dev>
References: <335133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335133/commits/55a2b3eb0c016c3a450dec784a9d1a70051d6df8
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #335130

For complete description of problem with video see
https://github.com/andmarti1424/sc-im/issues/884
---
 pkgs/by-name/sc/sc-im/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sc/sc-im/package.nix b/pkgs/by-name/sc/sc-im/package.nix
index c8d90823863f..978b858c6458 100644
--- a/pkgs/by-name/sc/sc-im/package.nix
+++ b/pkgs/by-name/sc/sc-im/package.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
+  # https://github.com/andmarti1424/sc-im/issues/884
+  hardeningDisable = [ "fortify" ];
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
 
   postInstall = ''
