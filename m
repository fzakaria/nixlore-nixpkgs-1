From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: add gio-networking for embedded browser
Date: Thu, 10 Oct 2024 06:39:29 +0000
Message-ID: <347675.patch.042afa604cfd@nixpkgs.nixlore.dev>
In-Reply-To: <347675@nixpkgs.nixlore.dev>
References: <347675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347675/commits/042afa604cfd90f5386ad25cfc90cb12442e43ec
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, login with the non-external browser results in:

> 2024-10-10T06:15:23Z WARN  gpauth::auth_window] Failed to load uri: <uri> with error: TLS/SSL support not available; install glib-networking

The login flow seems to work after adding glib-networking to
GIO_EXTRA_MODULES by wrapping the `gpclient` program.
---
 pkgs/by-name/gp/gpclient/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 786123e74d44..49277a0a2462 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -1,6 +1,8 @@
 {
   rustPlatform,
+  glib-networking,
   gpauth,
+  makeWrapper,
   openconnect,
   openssl,
   perl,
@@ -15,11 +17,15 @@ rustPlatform.buildRustPackage rec {
   buildAndTestSubdir = "apps/gpclient";
   cargoHash = "sha256-aJYFBvVrj1n2+9WLLBH5WTRRzTle19LsdJ2DielJYik=";
 
-  nativeBuildInputs = [ perl ];
+  nativeBuildInputs = [
+    perl
+    makeWrapper
+  ];
   buildInputs = [
     gpauth
     openconnect
     openssl
+    glib-networking
   ];
 
   preConfigure = ''
@@ -34,6 +40,11 @@ rustPlatform.buildRustPackage rec {
     cp packaging/files/usr/share/applications/gpgui.desktop $out/share/applications/gpgui.desktop
   '';
 
+  preFixup = ''
+    wrapProgram "$out/bin/gpclient" \
+      --prefix GIO_EXTRA_MODULES : ${glib-networking}/lib/gio/modules
+  '';
+
   postFixup = ''
     substituteInPlace $out/share/applications/gpgui.desktop \
       --replace-fail /usr/bin/gpclient $out/bin/gpclient
