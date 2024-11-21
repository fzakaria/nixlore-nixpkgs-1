From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pantheon.elementary-settings-daemon: Backport fwupd 2.0.0 support
Date: Thu, 21 Nov 2024 12:21:22 +0000
Message-ID: <357882.patch.d8e545500a7a@nixpkgs.nixlore.dev>
In-Reply-To: <357882@nixpkgs.nixlore.dev>
References: <357882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357882/commits/d8e545500a7adbf0a4c010dee1c055f33248c232
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See fwupd@fbcffc7 ("Use typdef enums in more places to ensure type safety").
---
 .../services/elementary-settings-daemon/default.nix    | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
index 744c546987b5..5c84dffec72a 100644
--- a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , nix-update-script
 , meson
 , ninja
@@ -34,6 +35,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-w5dRQPRsM52wqusTLLPmKmVwoBFS+pHOokfDmCDxVWM=";
   };
 
+  patches = [
+    # Fix build with fwupd 2.0.0
+    # https://github.com/elementary/settings-daemon/pull/169
+    (fetchpatch {
+      url = "https://github.com/elementary/settings-daemon/commit/f9f9e6c49ef89451ad45aa8314769a0358a5e481.patch";
+      hash = "sha256-zLONUqRwODK3JXaoymztEfOIJONJpwcTp5AWv0Vl+EI=";
+    })
+  ];
+
   nativeBuildInputs = [
     desktop-file-utils
     gobject-introspection
