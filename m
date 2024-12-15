From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] gnome-weather: remove absolute path in desktop entry
Date: Sun, 15 Dec 2024 13:51:50 +0000
Message-ID: <365374.patch.8cbff0d24cc0@nixpkgs.nixlore.dev>
In-Reply-To: <365374@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374/commits/8cbff0d24cc04f7ad7e24c144e353e3c43ad5eff
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit dc278337657dcdfdf632109b0769384109a7ec0e)
---
 pkgs/by-name/gn/gnome-weather/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-weather/package.nix b/pkgs/by-name/gn/gnome-weather/package.nix
index 99a475963d3f..edbfa6503a97 100644
--- a/pkgs/by-name/gn/gnome-weather/package.nix
+++ b/pkgs/by-name/gn/gnome-weather/package.nix
@@ -55,8 +55,7 @@ stdenv.mkDerivation rec {
     # entry point to the wrapped binary we get back to a wrapped
     # binary.
     substituteInPlace "data/org.gnome.Weather.service.in" \
-        --replace "Exec=@DATA_DIR@/@APP_ID@" \
-                  "Exec=$out/bin/gnome-weather"
+        --replace-fail "Exec=@DATA_DIR@/@APP_ID@" "Exec=gnome-weather"
 
     chmod +x meson_post_install.py
     patchShebangs meson_post_install.py
