From: "Kopatz" <7265381+Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrio-desktop: add libGL to libPath This fixes the program not being able to use the GPU.
Date: Wed, 20 Dec 2023 17:03:20 +0000
Message-ID: <275689.patch.791dbe138d3f@nixpkgs.nixlore.dev>
In-Reply-To: <275689@nixpkgs.nixlore.dev>
References: <275689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275689/commits/791dbe138d3f7dd69feaae7c9519199313cc108d
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tetrio-desktop/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/tetrio-desktop/default.nix b/pkgs/games/tetrio-desktop/default.nix
index a48f2b22138a..e31491e94c90 100644
--- a/pkgs/games/tetrio-desktop/default.nix
+++ b/pkgs/games/tetrio-desktop/default.nix
@@ -6,6 +6,7 @@
 , wrapGAppsHook
 , alsa-lib
 , cups
+, libGL
 , libX11
 , libXScrnSaver
 , libXtst
@@ -49,6 +50,7 @@ stdenv.mkDerivation rec {
   ];
 
   libPath = lib.makeLibraryPath [
+    libGL
     libpulseaudio
     systemd
   ];
