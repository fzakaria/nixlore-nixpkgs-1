From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbguard: use upstream patch for new protobuf API
Date: Wed, 07 May 2025 10:58:18 +0000
Message-ID: <404892.patch.ba960f89e575@nixpkgs.nixlore.dev>
In-Reply-To: <404892@nixpkgs.nixlore.dev>
References: <404892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404892/commits/ba960f89e57522be5b3dfe5e19a1dd200d78049b
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbguard/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/us/usbguard/package.nix b/pkgs/by-name/us/usbguard/package.nix
index 9c2c6a2a495b..4122f28fded2 100644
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
+    # The patch is taken from upstream's main branch. Drop it for the next release.
+    (fetchpatch {
+      name = "Adapt-for-protobuf-30.0-API-changes-650.patch";
+      url = "https://github.com/USBGuard/usbguard/commit/52e32de1312ba72d92b2f501d3c0485b5d7a5169.patch";
+      hash = "sha256-Ywu35a/+gEfeI0korngXtzD0mXK2K1A6ayiGDiEBZg0=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     installShellFiles
