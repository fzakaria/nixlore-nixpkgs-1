From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davix: unvendor rapidjson
Date: Sat, 21 Sep 2024 07:32:25 +0000
Message-ID: <343445.patch.52cd0dbdf0bc@nixpkgs.nixlore.dev>
In-Reply-To: <343445@nixpkgs.nixlore.dev>
References: <343445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343445/commits/52cd0dbdf0bc06671c18c38160cd2d177bd3e5a4
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks build after gcc 14 update

https://hydra.nixos.org/build/273238461
---
 pkgs/tools/networking/davix/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/davix/default.nix b/pkgs/tools/networking/davix/default.nix
index d3ae2cd02c27..13926c2d7d62 100644
--- a/pkgs/tools/networking/davix/default.nix
+++ b/pkgs/tools/networking/davix/default.nix
@@ -10,6 +10,7 @@
 , libuuid
 , curl
 , gsoap
+, rapidjson
 , Security
 , enableTools ? true
   # Use libcurl instead of libneon
@@ -30,10 +31,11 @@ stdenv.mkDerivation rec {
   pname = "davix" + lib.optionalString enableThirdPartyCopy "-copy";
   nativeBuildInputs = [ cmake pkg-config python3 ];
   buildInputs = [
-    openssl
-    libxml2
     boost
     curl
+    libxml2
+    openssl
+    rapidjson
   ]
   ++ lib.optional stdenv.isDarwin Security
   ++ lib.optional (!stdenv.isDarwin) libuuid
