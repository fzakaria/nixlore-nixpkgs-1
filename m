From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/54] libvncserver: backport patch for CMake 4
Date: Sat, 29 Mar 2025 22:09:25 +0000
Message-ID: <394444.patch.02bdd47f2288@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/02bdd47f2288251623c21473b4095717faf39edb
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/li/libvncserver/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libvncserver/package.nix b/pkgs/by-name/li/libvncserver/package.nix
index 85e83d0b0460..b4c94caccdbb 100644
--- a/pkgs/by-name/li/libvncserver/package.nix
+++ b/pkgs/by-name/li/libvncserver/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   libjpeg,
   openssl,
@@ -34,6 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # fix generated pkg-config files
     ./pkgconfig.patch
+
+    (fetchpatch {
+      name = "libvncserver-fix-cmake-4.patch";
+      url = "https://github.com/LibVNC/libvncserver/commit/e64fa928170f22a2e21b5bbd6d46c8f8e7dd7a96.patch";
+      hash = "sha256-AAZ3H34+nLqQggb/sNSx2gIGK96m4zatHX3wpyjNLOA=";
+    })
   ];
 
   nativeBuildInputs = [
