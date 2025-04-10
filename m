From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-osd: substitue path for `audio-volume-change.oga` file
Date: Thu, 10 Apr 2025 11:47:20 +0000
Message-ID: <397651.patch.c14ed78ea348@nixpkgs.nixlore.dev>
In-Reply-To: <397651@nixpkgs.nixlore.dev>
References: <397651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397651/commits/c14ed78ea34831e8fbc3614b9aa98c3319e6aca3
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path `/usr/share/sounds/freedesktop/stereo/audio-volume-change.oga`
is not accessible on NixOS because the directory `/usr` does not exist
on NixOS. But the `audio-volume-change.oga` file is available in the
`sound-theme-freedesktop` package. So substitute the full, FHS-compliant
path with the path of the `sound-theme-freedesktop` package from the Nix
store.
---
 pkgs/by-name/co/cosmic-osd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
index 31be64525d5e..bef80f5a04bb 100644
--- a/pkgs/by-name/co/cosmic-osd/package.nix
+++ b/pkgs/by-name/co/cosmic-osd/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  sound-theme-freedesktop,
   rustPlatform,
   libcosmicAppHook,
   pulseaudio,
@@ -20,6 +21,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-ezOeRgqI/GOWFknUVZI7ZLEy1GYaBI+/An83HWKL6ho=";
   };
 
+  postPatch = ''
+    substituteInPlace src/components/app.rs \
+      --replace-fail '/usr/share/sounds/freedesktop/stereo/audio-volume-change.oga' '${sound-theme-freedesktop}/share/sounds/freedesktop/stereo/audio-volume-change.oga'
+  '';
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-vYehF2RjPrTZiuGcRUe4XX3ftRo7f+SIoKizD/kOtR8=";
 
