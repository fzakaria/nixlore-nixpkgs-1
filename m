From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwayland: unbork
Date: Thu, 29 Aug 2024 06:49:09 +0000
Message-ID: <338118.patch.416d4d536a3a@nixpkgs.nixlore.dev>
In-Reply-To: <338118@nixpkgs.nixlore.dev>
References: <338118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338118/commits/416d4d536a3a51ed195d0b6bdb58ed92432ab6a3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason qtwayland doesn't fail to configure if it can't find wayland-scanner,
and instead just builds nothing, so this wasn't noticed before.

Propagating wayland-scanner both ways because we need both the tool in /bin and
the protocols in cmake's search path.
---
 pkgs/development/libraries/qt-6/modules/qtwayland.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 8d2fad7cf9da..26764899b96f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -2,6 +2,7 @@
 , qtbase
 , qtdeclarative
 , wayland
+, wayland-scanner
 , pkg-config
 , libdrm
 , fetchpatch
@@ -9,8 +10,11 @@
 
 qtModule {
   pname = "qtwayland";
-  propagatedBuildInputs = [ qtbase qtdeclarative ];
-  propagatedNativeBuildInputs = [ wayland ];
+  # wayland-scanner needs to be propagated as both build
+  # (for the wayland-scanner binary) and host (for the
+  # actual wayland.xml protocol definition)
+  propagatedBuildInputs = [ qtbase qtdeclarative wayland-scanner ];
+  propagatedNativeBuildInputs = [ wayland wayland-scanner ];
   buildInputs = [ wayland libdrm ];
   nativeBuildInputs = [ pkg-config ];
 
