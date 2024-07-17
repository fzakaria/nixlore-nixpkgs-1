From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-randr: fix cross compilation
Date: Wed, 17 Jul 2024 09:01:09 +0000
Message-ID: <327863.patch.d7c6aaa12742@nixpkgs.nixlore.dev>
In-Reply-To: <327863@nixpkgs.nixlore.dev>
References: <327863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327863/commits/d7c6aaa12742fc4b7b7151885c24b96a90159baf
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, the build process wasn't able to find `pkg-config` to discover
`wayland-scanner` in `$PATH`, which is a nativeBuildInput.
---
 pkgs/tools/wayland/wlr-randr/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/wayland/wlr-randr/default.nix b/pkgs/tools/wayland/wlr-randr/default.nix
index 6d470aae1971..6c284fdf2b15 100644
--- a/pkgs/tools/wayland/wlr-randr/default.nix
+++ b/pkgs/tools/wayland/wlr-randr/default.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   nativeBuildInputs = [ meson ninja pkg-config wayland-scanner ];
   buildInputs = [ wayland ];
+  depsBuildBuild = [
+    pkg-config
+  ];
 
   meta = with lib; {
     description = "Xrandr clone for wlroots compositors";
