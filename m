From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasmatube: add missing deps
Date: Tue, 12 Mar 2024 17:45:39 +0000
Message-ID: <295377.patch.c32c94363916@nixpkgs.nixlore.dev>
In-Reply-To: <295377@nixpkgs.nixlore.dev>
References: <295377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295377/commits/c32c94363916e8e598efaa9d9f536a39ff1333ad
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #295375
---
 pkgs/kde/gear/plasmatube/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/plasmatube/default.nix b/pkgs/kde/gear/plasmatube/default.nix
index db28e47c78c8..8d4f950842e3 100644
--- a/pkgs/kde/gear/plasmatube/default.nix
+++ b/pkgs/kde/gear/plasmatube/default.nix
@@ -1,15 +1,20 @@
 {
+  lib,
   mkKdeDerivation,
   qtquick3d,
   qtsvg,
   purpose,
+  qqc2-desktop-style,
   pkg-config,
   mpv,
+  yt-dlp,
 }:
 mkKdeDerivation {
   pname = "plasmatube";
 
   extraNativeBuildInputs = [pkg-config];
-  extraBuildInputs = [qtquick3d qtsvg mpv];
+  extraBuildInputs = [qtquick3d qtsvg mpv qqc2-desktop-style];
   extraPropagatedBuildInputs = [purpose];
+
+  qtWrapperArgs = ["--prefix" "PATH" ":" (lib.makeBinPath [ yt-dlp ])];
 }
