From: "Erik Tollerud" <erik.tollerud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freecad: update python packages to 3.12
Date: Mon, 19 May 2025 02:30:04 +0000
Message-ID: <408577.patch.2485c747cc44@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577/commits/2485c747cc444bb13e98b004b0fac22244e61ee2
X-GitHub-Login: eteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the freecad python deps are based on the python nix package, which was
updated to 3.12 but freecad's python deps were still 3.11.  This commit
updates the dependent packages to be for 3.12.
---
 pkgs/by-name/fr/freecad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 0f772a389cf2..e95edc9c7e91 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -24,7 +24,7 @@
   opencascade-occt_7_6,
   opencascade-occt,
   pkg-config,
-  python311Packages,
+  python312Packages,
   spaceNavSupport ? stdenv.hostPlatform.isLinux,
   ifcSupport ? false,
   stdenv,
@@ -40,7 +40,7 @@
   qt6,
 }:
 let
-  inherit (python311Packages)
+  inherit (python312Packages)
     boost
     gitpython
     ifcopenshell
