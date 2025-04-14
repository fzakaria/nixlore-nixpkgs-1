From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flowblade: add desktop-file-utils to native-build-inputs
Date: Mon, 14 Apr 2025 09:19:05 +0000
Message-ID: <398525.patch.fa7f9528988d@nixpkgs.nixlore.dev>
In-Reply-To: <398525@nixpkgs.nixlore.dev>
References: <398525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398525/commits/fa7f9528988d5b59341827a33a74c499d5ff9ea0
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flowblade doesn't expose a .desktop file for the user so I believe adding `desktop-file-utils` to `nativeBuildInputs` should handle it

note that there are also mimetypes, appdata and other files yet to placed in the correct places but I'm not sure how, i would appreciate if someone could assist me with this
---
 pkgs/by-name/fl/flowblade/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flowblade/package.nix b/pkgs/by-name/fl/flowblade/package.nix
index f7e539bae1bc..9152ab4ec707 100644
--- a/pkgs/by-name/fl/flowblade/package.nix
+++ b/pkgs/by-name/fl/flowblade/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  desktop-file-utils,
   stdenv,
   ffmpeg,
   frei0r,
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    desktop-file-utils
     gobject-introspection
     makeWrapper
     wrapGAppsHook3
