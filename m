From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xmrig-proxy: use new apple sdk pattern
Date: Thu, 02 Jan 2025 16:52:22 +0000
Message-ID: <370297.patch.6f2ff58e43b8@nixpkgs.nixlore.dev>
In-Reply-To: <370297@nixpkgs.nixlore.dev>
References: <370297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370297/commits/6f2ff58e43b8c530b2e8b12ec73a0faef7a194aa
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmrig-proxy/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/xm/xmrig-proxy/package.nix b/pkgs/by-name/xm/xmrig-proxy/package.nix
index 7090f85483b4..3bbc7ee70883 100644
--- a/pkgs/by-name/xm/xmrig-proxy/package.nix
+++ b/pkgs/by-name/xm/xmrig-proxy/package.nix
@@ -6,12 +6,8 @@
   libuv,
   libmicrohttpd,
   openssl,
-  darwin,
 }:
 
-let
-  inherit (darwin.apple_sdk_11_0.frameworks) CoreServices IOKit;
-in
 stdenv.mkDerivation rec {
   pname = "xmrig-proxy";
   version = "6.22.0";
@@ -35,16 +31,11 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  buildInputs =
-    [
-      libuv
-      libmicrohttpd
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreServices
-      IOKit
-    ];
+  buildInputs = [
+    libuv
+    libmicrohttpd
+    openssl
+  ];
 
   installPhase = ''
     runHook preInstall
