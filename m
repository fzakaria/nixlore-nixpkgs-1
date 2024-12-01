From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: remove FLATPAK option
Date: Sun, 01 Dec 2024 11:06:29 +0000
Message-ID: <360738.patch.8e5d2ec24ad2@nixpkgs.nixlore.dev>
In-Reply-To: <360738@nixpkgs.nixlore.dev>
References: <360738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360738/commits/8e5d2ec24ad2289718e644706f7d3577ae69c75e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, this breaks building, as this option requires wxGTK3 with
webkit2gtk-4.1 support. As there is no release yet with support for that
and backporting https://github.com/wxWidgets/wxWidgets/pull/23633 is
difficult, let's revert to the previous (vendored) build behavior.

Previously introduced in 0a92232f3f151072f99beb0c59946af09b120faf

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 7de65171332bc1f3b375e3e0aa88b58ebbfbb454)
---
 pkgs/by-name/or/orca-slicer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 6bf780911104..d6d8c4a93847 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -28,6 +28,8 @@ bambu-studio.overrideAttrs (
       )
     '';
 
+    cmakeFlags = lib.remove "-DFLATPAK=1" previousAttrs.cmakeFlags or [ ];
+
     # needed to prevent collisions between the LICENSE.txt files of
     # bambu-studio and orca-slicer.
     postInstall = ''
