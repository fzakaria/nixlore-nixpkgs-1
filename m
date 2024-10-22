From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screentest: unstable-2021-05-10 -> 3.0
Date: Tue, 22 Oct 2024 10:07:27 +0000
Message-ID: <350445.patch.f6f6d58c841e@nixpkgs.nixlore.dev>
In-Reply-To: <350445@nixpkgs.nixlore.dev>
References: <350445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350445/commits/f6f6d58c841e6c5c6dc56fbfa8cd2858aff18a28
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screentest/package.nix | 41 ++++++++++++--------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sc/screentest/package.nix b/pkgs/by-name/sc/screentest/package.nix
index 6d671f608903..df4922afb922 100644
--- a/pkgs/by-name/sc/screentest/package.nix
+++ b/pkgs/by-name/sc/screentest/package.nix
@@ -1,43 +1,40 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, intltool
-, pkg-config
-, gtk2
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "screentest";
-  version = "unstable-2021-05-10";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "TobiX";
     repo = "screentest";
-    rev = "780e6cbbbbd6ba93e246e7747fe593b40c4e2747";
-    hash = "sha256-TJ47c77vQ/aRBJ2uEiFLuAR4dd4CMEo+iAAx0HCFbmA=";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-dbag1EAD+6+srfu/eqSl3CWlZtSopioQjyBQRJcUggA=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
-    autoreconfHook
-    intltool
+    meson
+    ninja
     pkg-config
-    gtk2 # for autoconf macros
+    wrapGAppsHook3
   ];
 
-  buildInputs = [
-    gtk2
-  ];
-
-  meta = with lib; {
+  meta = {
     description = "Simple screen testing tool";
     mainProgram = "screentest";
     homepage = "https://github.com/TobiX/screentest";
-    changelog = "https://github.com/TobiX/screentest/blob/${finalAttrs.src.rev}/NEWS";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ evils ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/TobiX/screentest/blob/${finalAttrs.version}/NEWS";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ evils ];
+    platforms = lib.platforms.unix;
   };
 })
