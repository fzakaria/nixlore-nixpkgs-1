From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinysparql: add patch making the dbus optional
Date: Thu, 10 Jul 2025 18:18:55 +0000
Message-ID: <424119.patch.82d9e2d84551@nixpkgs.nixlore.dev>
In-Reply-To: <424119@nixpkgs.nixlore.dev>
References: <424119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424119/commits/82d9e2d845513fa59d5b69e7da0c729714b9c679
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes broken cross compilation due to
f78aa37a7b03d05a5576ac71a53267b5f6fc68c4.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ti/tinysparql/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index 62c0fd789133..933d502f4b7a 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  fetchpatch2,
   gettext,
   meson,
   mesonEmulatorHook,
@@ -113,6 +114,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  patches = [
+    (fetchpatch2 {
+      name = "make-dbus-dep-optional.patch";
+      url = "https://gitlab.gnome.org/GNOME/tinysparql/-/commit/31b5a793cd40cdce032e0f7d7c3ef7841c6e3691.patch?full_index=1";
+      hash = "sha256-YoWJEa2bFIjZdPW9pJ3iHTxi0dvveYDjKaDokcIvnj8=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs \
       utils/data-generators/cc/generate
