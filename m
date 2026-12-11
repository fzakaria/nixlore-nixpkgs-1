From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] networkmanager-strongswan: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:08:39 +0000
Message-ID: <600995.patch.bc487ccda470@nixpkgs.nixlore.dev>
In-Reply-To: <600995@nixpkgs.nixlore.dev>
References: <600995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600995/commits/bc487ccda4708700603682225e82de968edd5fc1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-strongswan/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanager-strongswan/package.nix b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
index 5356a0c52696..10a516615e95 100644
--- a/pkgs/by-name/ne/networkmanager-strongswan/package.nix
+++ b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  glib,
   intltool,
   pkg-config,
   networkmanager,
@@ -22,7 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-OpHK38x8dGFkcLKw+A203BfxAzYrOG7XY0edhQBQG2c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    glib # glib-compile-resources
+    gtk4 # gtk4-builder-tool
     intltool
     pkg-config
   ];
