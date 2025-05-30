From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlstarlet: fix build
Date: Fri, 30 May 2025 16:35:11 +0000
Message-ID: <412407.patch.ad09d3532bd0@nixpkgs.nixlore.dev>
In-Reply-To: <412407@nixpkgs.nixlore.dev>
References: <412407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412407/commits/ad09d3532bd0d02bc6b30f2bd1e25e5769c15c2e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is dead since 2018.

Fixes: e258dc4b328f ("libxml2: 2.13.8 -> 2.14.3")
---
 pkgs/by-name/xm/xmlstarlet/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
index 574b2d87c738..4616e388c280 100644
--- a/pkgs/by-name/xm/xmlstarlet/package.nix
+++ b/pkgs/by-name/xm/xmlstarlet/package.nix
@@ -33,6 +33,11 @@ stdenv.mkDerivation rec {
       url = "https://sourceforge.net/p/xmlstar/patches/_discuss/thread/890e29655a/66ca/attachment/0001-Fix-build-with-libxml2-2.12.patch";
       hash = "sha256-XEk7aFOdrzdec1j2ffERJQbLH0AUNJA52QwA9jf4XWA=";
     })
+    (fetchurl {
+      name = "libxml-2.14.patch";
+      url = "https://github.com/termux/termux-packages/raw/39135f3f1190268d127b998c2c6040d9af611ba5/packages/xmlstarlet/libxml2-2.14-attribute-unused.patch";
+      hash = "sha256-zHkUQsrhPLWI3kdfCITbcixpBmDRmxSM2Viz5R+8q5E=";
+    })
   ];
 
   preConfigure = ''
