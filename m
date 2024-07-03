From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] handbrake: internalize darwin
Date: Wed, 03 Jul 2024 21:29:10 +0000
Message-ID: <324418.patch.e5b1d675b0a2@nixpkgs.nixlore.dev>
In-Reply-To: <324418@nixpkgs.nixlore.dev>
References: <324418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324418/commits/e5b1d675b0a268bd336bd3791973486c90190f8a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/handbrake/default.nix | 15 ++++++++-------
 pkgs/top-level/all-packages.nix               |  5 +----
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index f9761bd85bb5..0dc3ebc0fe38 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -7,8 +7,8 @@
 # be nice to add the native GUI (and/or the GTK GUI) as an option too, but that
 # requires invoking the Xcode build system, which is non-trivial for now.
 
-{ stdenv
-, lib
+{ lib
+, stdenv
 , fetchFromGitHub
 , fetchpatch
   # For tests
@@ -59,10 +59,7 @@
 , libdvdcss
 , libbluray
   # Darwin-specific
-, AudioToolbox
-, Foundation
-, libobjc
-, VideoToolbox
+, darwin
   # GTK
   # NOTE: 2019-07-19: The gtk3 package has a transitive dependency on dbus,
   # which in turn depends on systemd. systemd is not supported on Darwin, so
@@ -266,7 +263,11 @@ let
       udev
     ]
     ++ optional useFdk fdk_aac
-    ++ optionals stdenv.isDarwin [ AudioToolbox Foundation libobjc VideoToolbox ]
+    ++ optionals stdenv.isDarwin
+      ([ darwin.libobjc ]
+       ++ (with darwin.apple_sdk.frameworks; [
+         AudioToolbox Foundation VideoToolbox
+       ]))
     # NOTE: 2018-12-27: Handbrake supports nv-codec-headers for Linux only,
     # look at ./make/configure.py search "enable_nvenc"
     ++ optional stdenv.isLinux nv-codec-headers;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 343d36b57e36..bae1bf6f6d05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32097,10 +32097,7 @@ with pkgs;
 
   lxdvdrip = callPackage ../applications/video/lxdvdrip { };
 
-  handbrake = callPackage ../applications/video/handbrake {
-    inherit (darwin.apple_sdk.frameworks) AudioToolbox Foundation VideoToolbox;
-    inherit (darwin) libobjc;
-  };
+  handbrake = callPackage ../applications/video/handbrake { };
 
   handlr = callPackage ../tools/misc/handlr { };
 
