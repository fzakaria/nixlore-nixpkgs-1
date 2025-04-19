From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sdl3-image: add updateScript
Date: Sat, 19 Apr 2025 13:44:48 +0000
Message-ID: <400078.patch.c705d86bbc57@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078/commits/c705d86bbc578c593717c8db14f5227f427e988e
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-image/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index eb50102c9641..70754f72b4d0 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -10,6 +10,7 @@
   validatePkgConfig,
   libpng,
   libjpeg,
+  nix-update-script,
   # Boolean flags
   enableTests ? true,
   enableSTB ? true,
@@ -66,6 +67,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SDLIMAGE_TESTS" enableTests)
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(3\\..*)"
+    ];
+  };
+
   meta = {
     description = "SDL image library";
     homepage = "https://github.com/libsdl-org/SDL_image";
