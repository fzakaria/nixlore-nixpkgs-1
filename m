From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcangjie: 1.4_rev_a73c1d8783f7b6526fd9b2cc44a669ffa5518d3d -> 1.4.0
Date: Thu, 14 Nov 2024 19:08:41 +0000
Message-ID: <355968.patch.2c73dd7077b5@nixpkgs.nixlore.dev>
In-Reply-To: <355968@nixpkgs.nixlore.dev>
References: <355968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355968/commits/2c73dd7077b54097013e4f2868b6ecd55120ab94
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0be43c908e5b9db97c97948fce73a5af98724f29)
---
 pkgs/by-name/li/libcangjie/package.nix | 47 +++++++++++++++-----------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/li/libcangjie/package.nix b/pkgs/by-name/li/libcangjie/package.nix
index ab562d9c1999..b9e40ee59d65 100644
--- a/pkgs/by-name/li/libcangjie/package.nix
+++ b/pkgs/by-name/li/libcangjie/package.nix
@@ -1,36 +1,45 @@
-{ lib, stdenv, autoconf, automake, libtool, m4, fetchurl, bash, pkg-config, sqlite }:
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  sqlite,
+  cppcheck,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libcangjie";
-  version = "1.4_rev_${rev}";
-  rev = "a73c1d8783f7b6526fd9b2cc44a669ffa5518d3d";
-
-  # fetchFromGitLab isn't working for some reason
-  src = fetchurl {
-    url = "https://gitlab.freedesktop.org/cangjie/libcangjie/-/archive/a73c1d8783f7b6526fd9b2cc44a669ffa5518d3d/libcangjie-a73c1d8783f7b6526fd9b2cc44a669ffa5518d3d.tar.gz";
-    sha256 = "sha256-j5IQ0hBefoF8p966YrfZgYCw7ht5twJhYi4l0NneukQ=";
+  version = "1.4.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "cangjie";
+    repo = "libcangjie";
+    rev = "v${version}";
+    hash = "sha256-LZRU2hbAC8xftPAIHDKCa2SfFLuH/PVqvjZmOSoUQwc=";
   };
 
-  nativeBuildInputs = [ pkg-config autoconf automake ];
-  buildInputs = [ libtool m4 sqlite ];
-
-  configureScript = "./autogen.sh";
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
 
-  preConfigure = ''
-    find . -name '*.sh' -exec sed -e 's@#!/bin/bash@${bash}/bin/bash@' -i '{}' ';'
-  '';
+  buildInputs = [
+    sqlite
+    cppcheck
+  ];
 
   doCheck = true;
 
   meta = {
     description = "C library implementing the Cangjie input method";
-    longDescription = ''
-      libcangjie is a library implementing the Cangjie input method.
-    '';
     homepage = "https://gitlab.freedesktop.org/cangjie/libcangjie";
     license = lib.licenses.lgpl3Plus;
-
     maintainers = [ lib.maintainers.linquize ];
     platforms = lib.platforms.all;
+    mainProgram = "libcangjie-cli";
   };
 }
