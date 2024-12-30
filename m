From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] notify-osd: use finalAttrs w/ mkDerivation
Date: Mon, 30 Dec 2024 05:42:57 +0000
Message-ID: <369308.patch.99e1037b351d@nixpkgs.nixlore.dev>
In-Reply-To: <369308@nixpkgs.nixlore.dev>
References: <369308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369308/commits/99e1037b351d7736bd72d29813fd195e1df26ba8
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notify-osd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/notify-osd/package.nix b/pkgs/by-name/no/notify-osd/package.nix
index b67cbd0f6009..96fb8f11bd5e 100644
--- a/pkgs/by-name/no/notify-osd/package.nix
+++ b/pkgs/by-name/no/notify-osd/package.nix
@@ -11,12 +11,12 @@
   gsettings-desktop-schemas,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "notify-osd";
   version = "0.9.34";
 
   src = fetchurl {
-    url = "https://launchpad.net/notify-osd/precise/${version}/+download/notify-osd-${version}.tar.gz";
+    url = "https://launchpad.net/notify-osd/precise/${finalAttrs.version}/+download/notify-osd-${finalAttrs.version}.tar.gz";
     sha256 = "0g5a7a680b05x27apz0y1ldl5csxpp152wqi42s107jymbp0s20j";
   };
 
@@ -47,4 +47,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.bodil ];
     platforms = platforms.linux;
   };
-}
+})
