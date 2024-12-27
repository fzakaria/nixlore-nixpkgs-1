From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtris: fix build by including time.h
Date: Fri, 27 Dec 2024 17:03:58 +0000
Message-ID: <368589.patch.1d3639ad9b1e@nixpkgs.nixlore.dev>
In-Reply-To: <368589@nixpkgs.nixlore.dev>
References: <368589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368589/commits/1d3639ad9b1e1bf0a7679a1940d9685c09520727
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtris/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xt/xtris/package.nix b/pkgs/by-name/xt/xtris/package.nix
index cf467bec037f..db5b1b34b431 100644
--- a/pkgs/by-name/xt/xtris/package.nix
+++ b/pkgs/by-name/xt/xtris/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
       s:mkdir:mkdir -p:g
       s:^CFLAGS:#CFLAGS:
     ' Makefile
+
+    sed -i '28i#include <time.h>' xtserv.c
+    sed -i '35i#include <time.h>' xtbot.c
   '';
   buildInputs = [ xorg.libX11 ];
 
