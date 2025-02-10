From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: fix invalid url
Date: Mon, 10 Feb 2025 20:00:57 +0000
Message-ID: <380981.patch.b6570625687d@nixpkgs.nixlore.dev>
In-Reply-To: <380981@nixpkgs.nixlore.dev>
References: <380981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380981/commits/b6570625687dee219dceaaea8efba52c08839a61
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves #380914.
---
 pkgs/by-name/sq/squid/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index 376621268646..5d2803944dcf 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -24,7 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "6.13";
 
   src = fetchurl {
-    url = "http://www.squid-cache.org/Versions/v6/squid-${finalAttrs.version}.tar.xz";
+    url = "https://github.com/squid-cache/squid/releases/download/SQUID_${
+      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }/squid-${finalAttrs.version}.tar.xz";
     hash = "sha256-Iy4FZ5RszAEVZTw8GPAeg/LZzEnEPZ3q2LMZrws1rVI=";
   };
 
