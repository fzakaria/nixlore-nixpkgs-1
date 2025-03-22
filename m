From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.mate-sensors-applet: Backport crash fix for glib 2.83.2
Date: Sat, 22 Mar 2025 14:12:46 +0000
Message-ID: <392104.patch.7eb04a13ccd3@nixpkgs.nixlore.dev>
In-Reply-To: <392104@nixpkgs.nixlore.dev>
References: <392104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392104/commits/7eb04a13ccd39fa483aa824817f65a3890e9e473
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.redhat.com/show_bug.cgi?id=2326719#c17
---
 pkgs/desktops/mate/mate-sensors-applet/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/mate/mate-sensors-applet/default.nix b/pkgs/desktops/mate/mate-sensors-applet/default.nix
index e6de3cd6f006..ee3a6fe51cee 100644
--- a/pkgs/desktops/mate/mate-sensors-applet/default.nix
+++ b/pkgs/desktops/mate/mate-sensors-applet/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   gettext,
   itstool,
@@ -25,6 +26,15 @@ stdenv.mkDerivation rec {
     sha256 = "1GU2ZoKvj+uGGCg8l4notw22/RfKj6lQrG9xAQIxWoE=";
   };
 
+  patches = [
+    # Fix an invalid pointer crash with glib 2.83.2
+    # https://github.com/mate-desktop/mate-sensors-applet/pull/137
+    (fetchpatch {
+      url = "https://github.com/mate-desktop/mate-sensors-applet/commit/9b74dc16d852a40d37f7ce6c236406959fd013e5.patch";
+      hash = "sha256-PjMc2uEFMljaiKOM5lf6MsdWztZkMfb2Vuxs9tgdaos=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
