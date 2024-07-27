From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdenlive, plasma5Packages.kdenlive: drop glaxnimate from inputs
Date: Sat, 27 Jul 2024 07:06:40 +0000
Message-ID: <330346.patch.a8c851bd9221@nixpkgs.nixlore.dev>
In-Reply-To: <330346@nixpkgs.nixlore.dev>
References: <330346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330346/commits/a8c851bd922128068f79bb3f631ddd5a5b63ebbd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not actually needed as a library, only as a binary, and adding it
leaks duplicate OpenCVs into the closure, which breaks rendering.

Fixes #329747
Fixes #209941
---
 pkgs/applications/kde/kdenlive/default.nix | 1 -
 pkgs/kde/gear/kdenlive/default.nix         | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
index d5d465b8c4fe..13a208fd9971 100644
--- a/pkgs/applications/kde/kdenlive/default.nix
+++ b/pkgs/applications/kde/kdenlive/default.nix
@@ -82,7 +82,6 @@ mkDerivation {
     kpurpose
     kdeclarative
     wrapGAppsHook3
-    glaxnimate
   ];
 
   # Both MLT and FFMpeg paths must be set or Kdenlive will complain that it
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index 059ed9456f18..cee597bce71f 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -36,7 +36,6 @@ mkKdeDerivation {
     mlt
     shared-mime-info
     libv4l
-    glaxnimate
   ];
 
   qtWrapperArgs = [
