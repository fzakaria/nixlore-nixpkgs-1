From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth-server: init at 1.8.2
Date: Thu, 30 May 2024 15:10:13 +0000
Message-ID: <315920.patch.96cab41ed209@nixpkgs.nixlore.dev>
In-Reply-To: <315920@nixpkgs.nixlore.dev>
References: <315920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315920/commits/96cab41ed209b317f0de88e9e5a341aab353e67b
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wesnoth/default.nix  | 17 ++++++++++++++---
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index 5017216aecc4..b8bd33013892 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -3,6 +3,10 @@
 , pango, gettext, boost, libvorbis, fribidi, dbus, libpng, pcre, openssl, icu
 , lua, curl
 , Cocoa, Foundation
+, testers
+, headless ? false
+, wesnoth
+, wesnoth-server
 }:
 
 stdenv.mkDerivation rec {
@@ -18,13 +22,19 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config ];
 
-  buildInputs = [ SDL2 SDL2_image SDL2_mixer SDL2_net SDL2_ttf pango gettext boost
-                  libvorbis fribidi dbus libpng pcre openssl icu lua curl ]
+  buildInputs = [boost openssl icu lua]
+                ++ lib.optionals (!headless) [dbus curl gettext libpng pcre SDL2 SDL2_image SDL2_mixer SDL2_net SDL2_ttf pango libvorbis fribidi ]
                 ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa Foundation];
 
   cmakeFlags = [
     "-DENABLE_SYSTEM_LUA=ON"
-  ];
+  ] ++ (lib.optionals (headless) ["-DENABLE_GAME=OFF"]);
+
+  passthru.tests.version = testers.testVersion {
+    package = if headless then wesnoth-server else wesnoth;
+    command = "${meta.mainProgram} --version";
+    version = version;
+  };
 
   NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework AppKit";
 
@@ -42,5 +52,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ abbradar ];
     platforms = platforms.unix;
+    mainProgram = if headless then "wesnothd" else "wesnoth";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eab95fa0321c..ab85c232e800 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17162,6 +17162,7 @@ with pkgs;
     };
   };
 
+  wesnoth-server = wesnoth.override { headless = true; };
   wesnoth-dev = wesnoth;
 
   inherit (callPackage ../games/xonotic { })
