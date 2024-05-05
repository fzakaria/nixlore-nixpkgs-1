From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] tracker: pull upstream fix for sqlite-3.45.3 compatibility
Date: Sun, 05 May 2024 15:34:58 +0000
Message-ID: <309297.patch.1a2e7b5dbbc3@nixpkgs.nixlore.dev>
In-Reply-To: <309297@nixpkgs.nixlore.dev>
References: <309297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309297/commits/1a2e7b5dbbc3dd51da696985eed48063c95372f9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tracker/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
index 45c5eb10152c..407fe5891c5c 100644
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, fetchpatch
 , gettext
 , meson
 , mesonEmulatorHook
@@ -42,6 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "Ulks/hm6/9FtvkdHW+fadQ29C2Mz/XrLYPqp2lvEDfI=";
   };
 
+  patches = [
+    # sqlite-3.45.3 compatibility upstream fix:
+    #   https://gitlab.gnome.org/GNOME/tracker/-/merge_requests/665
+    # TODO: remove with a next release
+    (fetchpatch {
+      name = "sqlite-3.45.3.patch";
+      url = "https://gitlab.gnome.org/GNOME/tracker/-/commit/0c576af6df5af2f1b8df9841fbb566fa52a4e382.patch";
+      hash = "sha256-NYZ6xPbmkO283eboRl205OQ0C7NpL/zd2RcWGsMZfrc=";
+    })
+  ];
+
   strictDeps = true;
 
   depsBuildBuild = [
