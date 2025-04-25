From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.falkon: backport patch to fix crash on startup
Date: Fri, 25 Apr 2025 18:19:43 +0000
Message-ID: <401832.patch.9e647ada5ea8@nixpkgs.nixlore.dev>
In-Reply-To: <401832@nixpkgs.nixlore.dev>
References: <401832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401832/commits/9e647ada5ea8d06e6ffe15dc547d53e6e049aef7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended upstream.
---
 pkgs/kde/gear/falkon/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/kde/gear/falkon/default.nix b/pkgs/kde/gear/falkon/default.nix
index daa26d9ce5e7..b41cbaa59a87 100644
--- a/pkgs/kde/gear/falkon/default.nix
+++ b/pkgs/kde/gear/falkon/default.nix
@@ -5,20 +5,32 @@
   qtwebengine,
   qttools,
   python3Packages,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "falkon";
 
+  # Fix crash on startup
+  # FIXME: remove in 25.04.1
+  patches = [
+    (fetchpatch {
+      url = "https://invent.kde.org/network/falkon/-/commit/31ba9472369256804400a2db36b3dca3b4be2d73.patch";
+      hash = "sha256-jLJjL4Bp03aZfM/OPXZzgL56T0C/2hHSzNERpbTitzw=";
+    })
+  ];
+
   extraNativeBuildInputs = [
     qttools
     qtwebchannel
     qtwebengine
   ];
+
   extraBuildInputs = [
     extra-cmake-modules
     qtwebchannel
     qtwebengine
     python3Packages.pyside6
   ];
+
   meta.mainProgram = "falkon";
 }
