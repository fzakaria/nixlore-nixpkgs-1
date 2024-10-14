From: =?utf-8?q?=C3=93lafur_Bjarki_Bogason?= <olafur@genkiinstruments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fireplace: nix-darwin bugfix
Date: Mon, 14 Oct 2024 14:56:19 +0000
Message-ID: <348547.patch.b32fbba3f626@nixpkgs.nixlore.dev>
In-Reply-To: <348547@nixpkgs.nixlore.dev>
References: <348547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348547/commits/b32fbba3f6260aaa9f6b05eb17e792ef3819e8fe
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fmt
---
 pkgs/by-name/fi/fireplace/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/fireplace/package.nix b/pkgs/by-name/fi/fireplace/package.nix
index f7791438ec55..1a41a09d851a 100644
--- a/pkgs/by-name/fi/fireplace/package.nix
+++ b/pkgs/by-name/fi/fireplace/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation {
     hash = "sha256-2NUE/zaFoGwkZxgvVCYXxToiL23aVUFwFNlQzEq9GEc=";
   };
 
+  makeFlags = lib.optional stdenv.hostPlatform.isDarwin [ "CC=cc" ];
+
   meta = {
     description = "Cozy fireplace in your terminal";
     homepage = "https://github.com/Wyatt915/fireplace";
