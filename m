From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emulationstation-de: fix cross build
Date: Mon, 20 Jan 2025 16:34:51 +0000
Message-ID: <375342.patch.d9cf42ca11e0@nixpkgs.nixlore.dev>
In-Reply-To: <375342@nixpkgs.nixlore.dev>
References: <375342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375342/commits/d9cf42ca11e07ae0a2d567f927048ac0ac8d8a3a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emulationstation-de/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/em/emulationstation-de/package.nix b/pkgs/by-name/em/emulationstation-de/package.nix
index 303ac29acb82..1ba44828bb45 100644
--- a/pkgs/by-name/em/emulationstation-de/package.nix
+++ b/pkgs/by-name/em/emulationstation-de/package.nix
@@ -10,6 +10,7 @@
   ffmpeg,
   freeimage,
   freetype,
+  gettext,
   harfbuzz,
   icu,
   libgit2,
@@ -31,8 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
     ./001-add-nixpkgs-retroarch-cores.patch
   ];
 
+  postPatch = ''
+    # ldd-based detection fails for cross builds
+    substituteInPlace CMake/Packages/FindPoppler.cmake \
+      --replace-fail 'GET_PREREQUISITES("''${POPPLER_LIBRARY}" POPPLER_PREREQS 1 0 "" "")' ""
+  '';
+
   nativeBuildInputs = [
     cmake
+    gettext # msgfmt
     pkg-config
   ];
 
