From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinysparql: remove systemd and dbus dependencies
Date: Sun, 01 Jun 2025 12:52:36 +0000
Message-ID: <412935.patch.e82b31a001a6@nixpkgs.nixlore.dev>
In-Reply-To: <412935@nixpkgs.nixlore.dev>
References: <412935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412935/commits/e82b31a001a6948e730d6f0743e7539648776d0a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing these are used for is determining what path to install
services to.  For D-Bus, there's a sensible default, but for systemd,
we have to specify.

I've also removed the platform check for installing the units, because
the main reason for it would have been to avoid the build failure, and
they shouldn't hurt and we have seen attempts to port systemd to other
platforms…
---
 pkgs/by-name/ti/tinysparql/package.nix | 34 ++++++++++----------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index 2024fbf72c38..62c0fd789133 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -26,7 +26,6 @@
   libsoup_3,
   json-glib,
   avahi,
-  systemd,
   dbus,
   man-db,
   writeText,
@@ -75,22 +74,17 @@ stdenv.mkDerivation (finalAttrs: {
       mesonEmulatorHook
     ];
 
-  buildInputs =
-    [
-      glib
-      libxml2
-      sqlite
-      icu
-      libsoup_3
-      libuuid
-      json-glib
-      avahi
-      libstemmer
-      dbus
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      systemd
-    ];
+  buildInputs = [
+    glib
+    libxml2
+    sqlite
+    icu
+    libsoup_3
+    libuuid
+    json-glib
+    avahi
+    libstemmer
+  ];
 
   nativeCheckInputs = [
     dbus
@@ -100,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags =
     [
       "-Ddocs=true"
+      "-Dsystemd_user_services_dir=${placeholder "out"}/lib/systemd/user"
       (lib.mesonEnable "introspection" withIntrospection)
       (lib.mesonEnable "vapi" withIntrospection)
     ]
@@ -114,10 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       [
         "--cross-file=${crossFile}"
       ]
-    )
-    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-      "-Dsystemd_user_services=false"
-    ];
+    );
 
   doCheck = true;
 
