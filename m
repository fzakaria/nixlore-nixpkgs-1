From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvd-vr: fix build with GCC 14
Date: Wed, 23 Apr 2025 17:17:01 +0000
Message-ID: <401182.patch.f0ebdac100f1@nixpkgs.nixlore.dev>
In-Reply-To: <401182@nixpkgs.nixlore.dev>
References: <401182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401182/commits/f0ebdac100f1004252046a885e81b89cace31027
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvd-vr/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dv/dvd-vr/package.nix b/pkgs/by-name/dv/dvd-vr/package.nix
index 3a807f009d2d..cea6368174dc 100644
--- a/pkgs/by-name/dv/dvd-vr/package.nix
+++ b/pkgs/by-name/dv/dvd-vr/package.nix
@@ -11,7 +11,12 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://www.pixelbeat.org/programs/dvd-vr/dvd-vr-${finalAttrs.version}.tar.gz";
     sha256 = "13wkdia3c0ryda40b2nzpb9vddimasgc4w95hvl0k555k9k8bl0r";
   };
-  makeFlags = [ "PREFIX=$(out)" ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    # Fix build with GCC 14
+    "CFLAGS=-Wno-error=incompatible-pointer-types"
+  ];
 
   meta = with lib; {
     homepage = "https://www.pixelbeat.org/programs/dvd-vr/";
