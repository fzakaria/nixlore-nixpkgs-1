From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] portaudio: propagate build inputs
Date: Mon, 31 Mar 2025 19:24:04 +0000
Message-ID: <394989.patch.79adbf57d740@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/79adbf57d740e4f56c859b90ae4bcf8a802be206
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index fcaee18098dc..ff8ee350b7a2 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -34,11 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     which
   ];
-  buildInputs = [
-    libjack2
-  ]
-  # Enabling alsa causes linux-only sources to be built
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+
+  propagatedBuildInputs =
+    [
+      libjack2
+    ]
+    # Enabling alsa causes linux-only sources to be built
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
@@ -53,11 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
                      'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # fixup .pc file to find alsa library
-    sed -i "s|-lasound|-L${lib.getLib alsa-lib}/lib -lasound|" "$out/lib/pkgconfig/"*.pc
-  '';
-
   meta = {
     description = "Portable cross-platform Audio API";
     homepage = "https://www.portaudio.com/";
