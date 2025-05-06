From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbguard: add patch for protobuf-30
Date: Tue, 06 May 2025 18:54:56 +0000
Message-ID: <404713.patch.f33e9d166570@nixpkgs.nixlore.dev>
In-Reply-To: <404713@nixpkgs.nixlore.dev>
References: <404713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404713/commits/f33e9d166570d192e45afb58c7536ff3beac09eb
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch from upstream.
---
 pkgs/by-name/us/usbguard/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/us/usbguard/package.nix b/pkgs/by-name/us/usbguard/package.nix
index 9c2c6a2a495b..3f904300ff0e 100644
--- a/pkgs/by-name/us/usbguard/package.nix
+++ b/pkgs/by-name/us/usbguard/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   installShellFiles,
   nixosTests,
@@ -33,6 +34,15 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      # Upstream compile fix, will become obsolete on update
+      name = "adapt.for.protobuf.30.0.API.changes.diff";
+      url = "https://github.com/USBGuard/usbguard/commit/52e32de1312ba72d92b2f501d3c0485b5d7a5169.diff";
+      sha256 = "sha256-Ywu35a/+gEfeI0korngXtzD0mXK2K1A6ayiGDiEBZg0=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     installShellFiles
