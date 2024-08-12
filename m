From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pavucontrol-qt: add missing `qtsvg` dependency
Date: Mon, 12 Aug 2024 19:18:43 +0000
Message-ID: <334209.patch.a7fd69562a34@nixpkgs.nixlore.dev>
In-Reply-To: <334209@nixpkgs.nixlore.dev>
References: <334209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334209/commits/a7fd69562a34afa08a61d02034edf8835b23c996
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For qt6, `qtsvg` needs to be explicitly installed for the icons to work
properly.

(cherry picked from commit bee9f561686ecd915d1d32e6e863a384f1770b98)
---
 pkgs/desktops/lxqt/pavucontrol-qt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
index 5761f53ba956..c5b0795f4b08 100644
--- a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
+++ b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
@@ -7,6 +7,7 @@
   lxqt-build-tools,
   pkg-config,
   qtbase,
+  qtsvg,
   qttools,
   qtwayland,
   wrapQtAppsHook,
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libpulseaudio
     qtbase
+    qtsvg
     qtwayland
   ];
 
