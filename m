From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtklock-userinfo-module: Fix segfault on login
Date: Thu, 26 Dec 2024 12:55:14 +0000
Message-ID: <368322.patch.ea9da69e1032@nixpkgs.nixlore.dev>
In-Reply-To: <368322@nixpkgs.nixlore.dev>
References: <368322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368322/commits/ea9da69e10323e091bdde1fe0d07d61f165cf1d3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtklock-userinfo-module/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
index 8bf94d73610e..9dd07de190b2 100644
--- a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -22,6 +23,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-d9S0Tj7aII2JQ5/PZmt8HaUIb5caoD4GND0PGvuRMn8=";
   };
 
+  patches = [
+    # Fix segfault with newer accountsservice on login
+    # Remove when version > 4.0.0
+    (fetchpatch {
+      name = "0001-gtklock-userinfo-module-Fix-segfault-on-login.patch";
+      url = "https://github.com/jovanlanik/gtklock-userinfo-module/commit/aa4b5832185d2dd9e7f88826fd9d03e3d5ea1ad6.patch";
+      hash = "sha256-BTCQpWNmMMim7zFet35zoB7VLkAbqCaKFpurdgH+3qg=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
