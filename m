From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ganv: unstable-2019-12-30 -> 1.8.2
Date: Sun, 14 Jul 2024 14:45:58 +0000
Message-ID: <327129.patch.b7adbafe6031@nixpkgs.nixlore.dev>
In-Reply-To: <327129@nixpkgs.nixlore.dev>
References: <327129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327129/commits/b7adbafe603166c825c450fd5ee4ffec67796240
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream changed their build system to meson,
which fixes the waf build issue with Python3.12
---
 pkgs/development/libraries/ganv/default.nix | 41 +++++++++++++++++----
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/ganv/default.nix b/pkgs/development/libraries/ganv/default.nix
index 1e4b8436e822..a75d2a856430 100644
--- a/pkgs/development/libraries/ganv/default.nix
+++ b/pkgs/development/libraries/ganv/default.nix
@@ -1,18 +1,45 @@
-{ lib, stdenv, fetchgit, graphviz, gtk2, gtkmm2, pkg-config, python3, wafHook }:
+{
+  lib,
+  stdenv,
+  fetchgit,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  graphviz,
+  gtk2,
+  gtkmm2,
+}:
 
 stdenv.mkDerivation rec {
   pname = "ganv";
-  version = "unstable-2019-12-30";
+  version = "1.8.2";
 
   src = fetchgit {
     url = "https://gitlab.com/drobilla/${pname}.git";
     fetchSubmodules = true;
-    rev = "90bd022f8909f92cc5290fdcfc76c626749e1186";
-    sha256 = "01znnalirbqxpz62fbw2c14c8xn117jc92xv6dhb3hln92k9x37f";
+    rev = "v${version}";
+    hash = "sha256-u9U8uMgDAhvriq4xrzqcwDxtaTBhEROB4yyrI5G1PDg=";
   };
 
-  nativeBuildInputs = [ pkg-config wafHook python3 gtk2 ];
-  buildInputs = [ graphviz gtkmm2 ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    graphviz
+    gtk2
+    gtkmm2
+  ];
+
+  mesonFlags = [
+    # Can't figure out how to make meson find 'libintl'
+    # for native language support
+    (lib.mesonEnable "nls" false)
+  ];
 
   strictDeps = true;
 
@@ -24,4 +51,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.goibhniu ];
     platforms = platforms.linux;
   };
-  }
+}
