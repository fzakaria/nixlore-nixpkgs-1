From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] siege: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:44 +0000
Message-ID: <600993.patch.256826bffe55@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/256826bffe559408f16b1986b63200a40a53e537
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siege/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/siege/package.nix b/pkgs/by-name/si/siege/package.nix
index a7eeb74f21d4..f758d328d83a 100644
--- a/pkgs/by-name/si/siege/package.nix
+++ b/pkgs/by-name/si/siege/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   openssl,
   zlib,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,9 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
       CFLAGS = "-Wno-int-conversion";
     };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     openssl
     zlib
+    bashNonInteractive # Shebangs of bombardment and siege.config
   ];
 
   prePatch = ''
