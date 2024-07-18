From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] musl: 1.2.3 -> 1.2.5
Date: Thu, 18 Jul 2024 02:18:16 +0000
Message-ID: <328072.patch.442f6c17f8f4@nixpkgs.nixlore.dev>
In-Reply-To: <328072@nixpkgs.nixlore.dev>
References: <328072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328072/commits/442f6c17f8f4ee8388bd23d0783932b7b22e8189
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musl/package.nix | 15 ---------------
 pkgs/by-name/mu/musl/sources.nix |  4 ++--
 2 files changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 19459d9dff50..c1e69ecc5cad 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -20,21 +20,6 @@ in
 stdenv.mkDerivation (finalAttrs: {
   inherit (sources.musl) pname version src;
 
-  patches = [
-    # Minor touchup to build system making dynamic linker symlink relative
-    (fetchurl {
-      url = "https://raw.githubusercontent.com/openwrt/openwrt/87606e25afac6776d1bbc67ed284434ec5a832b4/toolchain/musl/patches/300-relative.patch";
-      hash = "sha256-VmCd+2+b1dvRTmMKAmF+OjGsHvPEL7OgqRqYxXxuykE=";
-    })
-
-    # fix parsing lines with optional fields in fstab etc.
-    # NOTE: Remove for the next release since it has been merged upstream
-    (fetchurl {
-      url = "https://git.musl-libc.org/cgit/musl/patch/?id=751bee0ee727e8d8b003c87cff77ac76f1dbecd6";
-      sha256 = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
-    })
-  ];
-
   env = {
     NIX_DONT_SET_RPATH = true;
     CFLAGS = toString ([
diff --git a/pkgs/by-name/mu/musl/sources.nix b/pkgs/by-name/mu/musl/sources.nix
index 9deef7c18438..f6db3b798e07 100644
--- a/pkgs/by-name/mu/musl/sources.nix
+++ b/pkgs/by-name/mu/musl/sources.nix
@@ -47,11 +47,11 @@
   musl = let
     self = {
       pname = "musl";
-      version = "1.2.3";
+      version = "1.2.5";
 
       src = fetchurl {
         url = "https://musl.libc.org/releases/musl-${self.version}.tar.gz";
-        hash = "sha256-fVsLYGJSHkYn4JnkydyCSNMqMChelZt+7Kp4DPjP1KQ=";
+        hash = "sha256-qaEYu+hNh2TaDqDSizqz+uhHf8fkCF2QECuFlvx8deQ=";
       };
     };
   in
