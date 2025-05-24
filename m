From: "JS (normalc/ea)" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parabolic: patch out bypassing wrapped executables
Date: Sat, 24 May 2025 11:05:12 +0000
Message-ID: <410484.patch.c7f2a1e5f476@nixpkgs.nixlore.dev>
In-Reply-To: <410484@nixpkgs.nixlore.dev>
References: <410484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410484/commits/c7f2a1e5f476c82211a0b6975653153640e1d3c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #406983.

Co-authored-by: Seth Flynn <getchoo@tuta.io>
(cherry picked from commit e67aaa327a4dbeca5c0384c320400e12a887acb9)
---
 pkgs/by-name/pa/parabolic/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
index 093e8f024ba2..4f7c4b109e7b 100644
--- a/pkgs/by-name/pa/parabolic/package.nix
+++ b/pkgs/by-name/pa/parabolic/package.nix
@@ -40,6 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-B8/e5urhy5tAgHNd/PR3HlNQd0M0CxgC56nArFGlQ9c=";
   };
 
+  # Patches desktop file/dbus service bypassing wrapped executable
+  postPatch = ''
+    substituteInPlace "resources/linux/org.nickvision.tubeconverter.desktop.in" \
+      --replace-fail "@CMAKE_INSTALL_FULL_LIBDIR@/@PROJECT_NAME@/@OUTPUT_NAME@" \
+                     "@PROJECT_NAME@"
+
+    substituteInPlace "resources/linux/org.nickvision.tubeconverter.service.in" \
+      --replace-fail "@CMAKE_INSTALL_FULL_LIBDIR@/@PROJECT_NAME@/@OUTPUT_NAME@" \
+                     "@CMAKE_INSTALL_FULL_BINDIR@/@PROJECT_NAME@"
+  '';
+
   nativeBuildInputs =
     [
       cmake
