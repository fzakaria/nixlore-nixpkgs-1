From: "chiroptical" <chiroptical@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pleroma: support darwin
Date: Fri, 18 Oct 2024 00:01:24 +0000
Message-ID: <349428.patch.9ed7d6f6eb02@nixpkgs.nixlore.dev>
In-Reply-To: <349428@nixpkgs.nixlore.dev>
References: <349428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349428/commits/9ed7d6f6eb02b5e3c4a67e8b3954d2b0dceded3c
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pleroma/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index 565fb8ad52e3..88b0f14741fc 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   beamPackages,
   fetchFromGitHub,
   fetchFromGitLab,
@@ -11,6 +12,7 @@
   vips,
   pkg-config,
   glib,
+  darwin,
   ...
 }:
 
@@ -91,10 +93,16 @@ beamPackages.mixRelease rec {
 
       vix = prev.vix.override {
         nativeBuildInputs = [ pkg-config ];
-        buildInputs = [
-          vips
-          glib.dev
-        ];
+        buildInputs =
+          [
+            vips
+            glib.dev
+          ]
+          ++ lib.optionals stdenv.isDarwin [
+            darwin.apple_sdk.frameworks.Foundation
+            darwin.apple_sdk.frameworks.AppKit
+            darwin.apple_sdk.frameworks.Kerberos
+          ];
         VIX_COMPILATION_MODE = "PLATFORM_PROVIDED_LIBVIPS";
       };
 
