From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nexusmods-app: remove copyDesktopItems hook
Date: Tue, 01 Jul 2025 00:58:59 +0000
Message-ID: <421371.patch.8b51672a93a8@nixpkgs.nixlore.dev>
In-Reply-To: <421371@nixpkgs.nixlore.dev>
References: <421371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421371/commits/8b51672a93a81caf8fb672a472cedfcb4f7f9ef4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need this hook, because the desktop entries come from `src` and
don't need to be copied from `desktopItems` inputs.

See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-makeDesktopItem
for valid usage of `copyDesktopItems`.

(cherry picked from commit 64e4a7426bbe08621afb7ac21c930c52bee45d79)
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 1319e1f40166..b007391f716d 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -2,7 +2,6 @@
   _7zz,
   avalonia,
   buildDotnetModule,
-  copyDesktopItems,
   desktop-file-utils,
   dotnetCorePackages,
   fetchgit,
@@ -51,7 +50,6 @@ buildDotnetModule (finalAttrs: {
   nativeCheckInputs = [ _7zz ];
 
   nativeBuildInputs = [
-    copyDesktopItems
     imagemagick # For resizing SVG icon in postInstall
   ];
 
