From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibusMinimal: fix cross compilation
Date: Sat, 21 Jun 2025 07:00:55 +0000
Message-ID: <418644.patch.e3f4f3452b40@nixpkgs.nixlore.dev>
In-Reply-To: <418644@nixpkgs.nixlore.dev>
References: <418644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418644/commits/e3f4f3452b406c616c442bccb3a7aeea3ffd28ce
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 6c47a6b6e441..7f9e29b7e915 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -187,6 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
       isocodes
       json-glib
       libX11
+      vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
     ]
     ++ lib.optionals (!libOnly) [
       gtk3
@@ -194,7 +195,6 @@ stdenv.mkDerivation (finalAttrs: {
       gdk-pixbuf
       libdbusmenu-gtk3
       libnotify
-      vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
     ]
     ++ lib.optionals withWayland [
       libxkbcommon
