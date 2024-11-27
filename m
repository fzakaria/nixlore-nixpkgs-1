From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qtwayland: propagate wayland
Date: Wed, 27 Nov 2024 12:00:09 +0000
Message-ID: <359559.patch.c50f5405ba82@nixpkgs.nixlore.dev>
In-Reply-To: <359559@nixpkgs.nixlore.dev>
References: <359559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359559/commits/c50f5405ba82fc3eeb7ff73e146a27ccc2c477ab
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for e.g. telegram-desktop.
---
 pkgs/development/libraries/qt-6/modules/qtwayland.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index d3d55685f5fb..7b9091828dc1 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -13,9 +13,9 @@ qtModule {
   # wayland-scanner needs to be propagated as both build
   # (for the wayland-scanner binary) and host (for the
   # actual wayland.xml protocol definition)
-  propagatedBuildInputs = [ qtbase qtdeclarative wayland-scanner ];
-  propagatedNativeBuildInputs = [ wayland wayland-scanner ];
-  buildInputs = [ wayland libdrm ];
+  propagatedBuildInputs = [ qtbase qtdeclarative wayland wayland-scanner ];
+  propagatedNativeBuildInputs = [ wayland-scanner ];
+  buildInputs = [ libdrm ];
   nativeBuildInputs = [ pkg-config ];
 
   # Replace vendored wayland.xml with our matching version
