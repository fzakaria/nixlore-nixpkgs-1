From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xmrig: use new apple sdk pattern
Date: Thu, 02 Jan 2025 16:52:21 +0000
Message-ID: <370297.patch.532220669af5@nixpkgs.nixlore.dev>
In-Reply-To: <370297@nixpkgs.nixlore.dev>
References: <370297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370297/commits/532220669af5b69c2ae742dd7171c9e5e6e8b29b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmrig/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/xm/xmrig/package.nix b/pkgs/by-name/xm/xmrig/package.nix
index 9099e8e3dbfe..589b7ff35d35 100644
--- a/pkgs/by-name/xm/xmrig/package.nix
+++ b/pkgs/by-name/xm/xmrig/package.nix
@@ -7,12 +7,8 @@
 , openssl
 , hwloc
 , donateLevel ? 0
-, darwin
 }:
 
-let
-  inherit (darwin.apple_sdk_11_0.frameworks) Carbon CoreServices OpenCL;
-in
 stdenv.mkDerivation rec {
   pname = "xmrig";
   version = "6.22.2";
@@ -43,10 +39,6 @@ stdenv.mkDerivation rec {
     libmicrohttpd
     openssl
     hwloc
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Carbon
-    CoreServices
-    OpenCL
   ];
 
   inherit donateLevel;
