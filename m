From: "Ophestra Umiker" <contrib@ophivana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.phonon-vlc: fix src fetching
Date: Fri, 29 Nov 2024 16:20:05 +0000
Message-ID: <360156.patch.e4974969d585@nixpkgs.nixlore.dev>
In-Reply-To: <360156@nixpkgs.nixlore.dev>
References: <360156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360156/commits/e4974969d585fe15e49356369b0ceb59059be605
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source tarball no longer exists on the mirror. Replace it with the
phonon-vlc repository on invent.kde.org instead.
---
 pkgs/kde/misc/phonon-vlc/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/kde/misc/phonon-vlc/default.nix b/pkgs/kde/misc/phonon-vlc/default.nix
index 88f278d92986..f31bfc791db7 100644
--- a/pkgs/kde/misc/phonon-vlc/default.nix
+++ b/pkgs/kde/misc/phonon-vlc/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   mkKdeDerivation,
-  fetchurl,
+  fetchFromGitLab,
   qttools,
   libvlc,
 }:
@@ -9,9 +9,12 @@ mkKdeDerivation rec {
   pname = "phonon-vlc";
   version = "0.12.0";
 
-  src = fetchurl {
-    url = "mirror://kde/stable/phonon/phonon-backend-vlc/${version}/phonon-backend-vlc-${version}.tar.xz";
-    hash = "sha256-M4R53EUeS5SzyltXje90Hc+C9cYmooB9NiNb4tznyaU=";
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "libraries";
+    repo = "phonon-vlc";
+    rev = "v${version}";
+    hash = "sha256-voaPjz+rrJfNoFYYytS0PgwpJN7Ui19LxWxDSOpMbko=";
   };
 
   extraNativeBuildInputs = [ qttools ];
