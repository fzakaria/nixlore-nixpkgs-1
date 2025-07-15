From: "Steve Dee" <steved424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgpiod: add option to enable dbus-based tools (gpio-manager + gpiocli)
Date: Tue, 15 Jul 2025 19:41:07 +0000
Message-ID: <425547.patch.b4faedbe7913@nixpkgs.nixlore.dev>
In-Reply-To: <425547@nixpkgs.nixlore.dev>
References: <425547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425547/commits/b4faedbe79132bcb7086c3df83b3a1d51e4627ec
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgpiod/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libgpiod/package.nix b/pkgs/by-name/li/libgpiod/package.nix
index 9d3a6dc374d3..556520f932e9 100644
--- a/pkgs/by-name/li/libgpiod/package.nix
+++ b/pkgs/by-name/li/libgpiod/package.nix
@@ -6,7 +6,10 @@
   autoreconfHook,
   autoconf-archive,
   pkg-config,
+  libgudev,
+  glib,
   enable-tools ? true,
+  enable-dbus ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,9 +28,17 @@ stdenv.mkDerivation rec {
     autoreconfHook
   ];
 
+  buildInputs =
+    [ ]
+    ++ lib.optionals enable-dbus [
+      libgudev
+      glib
+    ];
+
   configureFlags = [
     "--enable-tools=${lib.boolToYesNo enable-tools}"
     "--enable-bindings-cxx"
+    (lib.enableFeature enable-dbus "dbus")
   ];
 
   passthru.updateScript = gitUpdater {
