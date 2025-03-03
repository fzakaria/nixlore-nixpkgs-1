From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] weston: add patch allowing neatvnc 0.9.0
Date: Mon, 03 Mar 2025 09:18:34 +0000
Message-ID: <386652.patch.03ca88a94329@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/03ca88a9432959b757446ef03e2d48333e671d09
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95590e9c1e7fd28aeb1b7d9c3cb5fa3bf69ebf65)
---
 pkgs/by-name/we/weston/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
index 6d3029025e55..38ffb0112b98 100644
--- a/pkgs/by-name/we/weston/package.nix
+++ b/pkgs/by-name/we/weston/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   meson,
   ninja,
   pkg-config,
@@ -55,6 +56,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-qBUFBbEmpZ33gf6MMMjm+H2nAT4XkDnrhEpbu8x8ebM=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # vnc: Allow neatvnc in version 0.9.0
+      # https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/1649
+      url = "https://gitlab.freedesktop.org/wayland/weston/-/commit/b4386289d614f26e89e1c6eb17e048826e925ed1.patch";
+      hash = "sha256-mkIOup44C9Kp42tFMXz8Sis4URmPi4t605MQG672nJU=";
+    })
+  ];
+
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
     meson
