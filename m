From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] Revert "gnome-weather: remove absolute path in desktop entry"
Date: Mon, 23 Dec 2024 22:53:24 +0000
Message-ID: <367765.patch.a9c7b47f0430@nixpkgs.nixlore.dev>
In-Reply-To: <367765@nixpkgs.nixlore.dev>
References: <367765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367765/commits/a9c7b47f04303b27ebde1be7e564d6b574400e0f
X-GitHub-Login: Bakan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mostly reverts commit dc278337657dcdfd (except the "--replace" ->
"--replace-fail" part).

Same as d37e098e8dc8ccf6 ('Revert "gnome-maps: remove absolute path in
desktop entry"'), this is not a desktop entry and dbus files should
contain full path to the application to start.

Closes #357955.

(cherry picked from commit f765c4f4e62a6ff0a70b71774f7cf373e0bfd1d4)
---
 pkgs/by-name/gn/gnome-weather/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-weather/package.nix b/pkgs/by-name/gn/gnome-weather/package.nix
index edbfa6503a97..05b4eb9564c3 100644
--- a/pkgs/by-name/gn/gnome-weather/package.nix
+++ b/pkgs/by-name/gn/gnome-weather/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     # entry point to the wrapped binary we get back to a wrapped
     # binary.
     substituteInPlace "data/org.gnome.Weather.service.in" \
-        --replace-fail "Exec=@DATA_DIR@/@APP_ID@" "Exec=gnome-weather"
+        --replace-fail "Exec=@DATA_DIR@/@APP_ID@" "Exec=$out/bin/gnome-weather"
 
     chmod +x meson_post_install.py
     patchShebangs meson_post_install.py
