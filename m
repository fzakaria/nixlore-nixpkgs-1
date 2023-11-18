From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.discover: build without PackageKit backend
Date: Sat, 18 Nov 2023 11:57:29 +0000
Message-ID: <268286.patch.739409177a38@nixpkgs.nixlore.dev>
In-Reply-To: <268286@nixpkgs.nixlore.dev>
References: <268286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268286/commits/739409177a3899ae3c131e49e3d9eb9868e5cb91
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It never worked on NixOS and Discover can't really handle it being broken nicely,
so just disable it at build time.
---
 pkgs/desktops/plasma-5/discover.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
index b9d3dd80a23c..2c2600845b24 100644
--- a/pkgs/desktops/plasma-5/discover.nix
+++ b/pkgs/desktops/plasma-5/discover.nix
@@ -8,7 +8,6 @@
 , flatpak
 , fwupd
 , ostree
-, packagekit-qt
 , pcre
 , util-linux
 , qtquickcontrols2
@@ -42,7 +41,6 @@ mkDerivation {
     flatpak
     fwupd
     ostree
-    packagekit-qt
     pcre
     util-linux
     qtquickcontrols2
