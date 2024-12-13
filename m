From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] pantheon.switchboard-plug-about: 8.0.0 -> 8.1.0
Date: Fri, 13 Dec 2024 15:30:13 +0000
Message-ID: <364951.patch.62767cb0cd52@nixpkgs.nixlore.dev>
In-Reply-To: <364951@nixpkgs.nixlore.dev>
References: <364951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364951/commits/62767cb0cd521ceb0d2a9d8b184fc2c4fe2ee531
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/switchboard-plug-about/compare/8.0.0...8.1.0
---
 .../apps/switchboard-plugs/about/default.nix     | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
index d2fc9ed07eec..be8a879d7288 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
   meson,
   ninja,
@@ -12,6 +11,7 @@
   libgee,
   libgtop,
   libgudev,
+  libsoup_3,
   granite7,
   gtk4,
   packagekit,
@@ -25,24 +25,15 @@
 
 stdenv.mkDerivation rec {
   pname = "switchboard-plug-about";
-  version = "8.0.0";
+  version = "8.1.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = pname;
     rev = version;
-    sha256 = "sha256-6b6nuOp4pEufHEmTraSfKpbtPuO3Z9hQJfvKuuyy7as=";
+    sha256 = "sha256-Z+dhNUGDDLxzPLAaFkvWA+d6YvfM5NayOMu3SKjswLs=";
   };
 
-  patches = [
-    # Fix build with fwupd 2.0.0
-    # https://github.com/elementary/switchboard-plug-about/pull/343
-    (fetchpatch {
-      url = "https://github.com/elementary/switchboard-plug-about/commit/6f8ba61cb3d82229e19358ede81b77f66dbb06a2.patch";
-      hash = "sha256-E9itq/KGzw36S1dAFoCowa/A2/f6Shx9F379nEIM2qI=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
@@ -60,6 +51,7 @@ stdenv.mkDerivation rec {
     libgee
     libgtop
     libgudev
+    libsoup_3
     packagekit
     polkit
     switchboard
