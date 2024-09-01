From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wike: fix cross compilation
Date: Sun, 01 Sep 2024 13:35:36 +0000
Message-ID: <338807.patch.14aefbb104ca@nixpkgs.nixlore.dev>
In-Reply-To: <338807@nixpkgs.nixlore.dev>
References: <338807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338807/commits/14aefbb104ca572b267e0d3cf23a543f88871682
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wike/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
index 0afd404e6a79..a22f51c16074 100644
--- a/pkgs/by-name/wi/wike/package.nix
+++ b/pkgs/by-name/wi/wike/package.nix
@@ -4,6 +4,7 @@
 , meson
 , ninja
 , pkg-config
+, pkgsCross
 , appstream-glib
 , desktop-file-utils
 , gobject-introspection
@@ -62,8 +63,14 @@ python3.pkgs.buildPythonApplication rec {
   dontWrapGApps = true;
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+
+    patchShebangs --update $out/share/wike/wike-sp
   '';
 
+  passthru = {
+    tests.cross = pkgsCross.aarch64-multiplatform.wike;
+  };
+
   meta = with lib; {
     description = "Wikipedia Reader for the GNOME Desktop";
     homepage = "https://github.com/hugolabe/Wike";
