From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] media-player-info: 24 -> 26
Date: Mon, 19 Aug 2024 20:38:21 +0000
Message-ID: <335911.patch.88b08cbccfc4@nixpkgs.nixlore.dev>
In-Reply-To: <335911@nixpkgs.nixlore.dev>
References: <335911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335911/commits/88b08cbccfc4deba9846aa662ec9062af3014a36
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://gitlab.freedesktop.org/media-player-info/media-player-info/-/tags/26
- https://gitlab.freedesktop.org/media-player-info/media-player-info/-/tags/25
---
 pkgs/data/misc/media-player-info/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/misc/media-player-info/default.nix b/pkgs/data/misc/media-player-info/default.nix
index 74fb44415296..bf7fe4da3020 100644
--- a/pkgs/data/misc/media-player-info/default.nix
+++ b/pkgs/data/misc/media-player-info/default.nix
@@ -1,16 +1,19 @@
-{ lib, stdenv, fetchurl, pkg-config, python3, udev, systemd }:
+{ lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config, python3, udev, systemd }:
 
 stdenv.mkDerivation rec {
   pname = "media-player-info";
-  version = "24";
+  version = "26";
 
-  src = fetchurl {
-    url = "https://www.freedesktop.org/software/media-player-info/${pname}-${version}.tar.gz";
-    sha256 = "0d0i7av8v369hzvlynwlrbickv1brlzsmiky80lrjgjh1gdldkz6";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "media-player-info";
+    repo = "media-player-info";
+    rev = version;
+    hash = "sha256-VoMr5Lxy6u/BA/9t65/S8AW41YU0FLp6eftYUVdoMjY=";
   };
 
   buildInputs = [ udev systemd ];
-  nativeBuildInputs = [ pkg-config python3 ];
+  nativeBuildInputs = [ autoreconfHook pkg-config python3 ];
 
   postPatch = ''
     patchShebangs ./tools
