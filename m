From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-extension-manager: fix black screen via upstream patch
Date: Fri, 22 Nov 2024 19:44:50 +0000
Message-ID: <358236.patch.0b58257f0846@nixpkgs.nixlore.dev>
In-Reply-To: <358236@nixpkgs.nixlore.dev>
References: <358236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358236/commits/0b58257f08469a0379a594555ae55e2828e9c0bc
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-extension-manager/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-extension-manager/package.nix b/pkgs/by-name/gn/gnome-extension-manager/package.nix
index 9b6167322aa5..05a868dde2d7 100644
--- a/pkgs/by-name/gn/gnome-extension-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-extension-manager/package.nix
@@ -18,6 +18,7 @@
 , glib
 , libbacktrace
 , text-engine
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -54,6 +55,13 @@ stdenv.mkDerivation rec {
     text-engine
   ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/mjakeman/extension-manager/commit/91d1c42a30e12131dc3c5afd8a709e7db2a95b70.patch";
+      hash = "sha256-NtsJeqclUx4L3wbyQ46ZCoo4IKSu4/HoT/FD20xriZ4=";
+    })
+  ];
+
   mesonFlags = [
     (lib.mesonOption "package" "Nix")
     (lib.mesonOption "distributor" "nixpkgs")
