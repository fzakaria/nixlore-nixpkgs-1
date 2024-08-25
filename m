From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayatana-indicator-messages: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 16:02:36 +0000
Message-ID: <337279.patch.80f6b1773483@nixpkgs.nixlore.dev>
In-Reply-To: <337279@nixpkgs.nixlore.dev>
References: <337279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337279/commits/80f6b177348351f531ea9fd4ed615c8f4d4dfd08
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayatana-indicator-messages/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
index bf1bf61c73b1..6018719f2cab 100644
--- a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
@@ -44,12 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       # Uses pkg_get_variable, cannot substitute prefix with that
       substituteInPlace data/CMakeLists.txt \
-        --replace "\''${SYSTEMD_USER_DIR}" "$out/lib/systemd/user"
+        --replace-fail "\''${SYSTEMD_USER_DIR}" "$out/lib/systemd/user"
 
       # Bad concatenation
       substituteInPlace libmessaging-menu/messaging-menu.pc.in \
-        --replace "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" '@CMAKE_INSTALL_FULL_LIBDIR@' \
-        --replace "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" '@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+        --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" '@CMAKE_INSTALL_FULL_LIBDIR@' \
+        --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" '@CMAKE_INSTALL_FULL_INCLUDEDIR@'
 
       # Fix tests with gobject-introspection 1.80 not installing GLib introspection data
       substituteInPlace tests/CMakeLists.txt \
