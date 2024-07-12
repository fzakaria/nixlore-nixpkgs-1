From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] spotifyd: set default arguments internally
Date: Fri, 12 Jul 2024 22:31:36 +0000
Message-ID: <326670.patch.acc1b3260e92@nixpkgs.nixlore.dev>
In-Reply-To: <326670@nixpkgs.nixlore.dev>
References: <326670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326670/commits/acc1b3260e9291eadd678096895f0f852b81e585
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotifyd/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix              |  7 +------
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
index 13c85e7d3584..c8745947d6a8 100644
--- a/pkgs/applications/audio/spotifyd/default.nix
+++ b/pkgs/applications/audio/spotifyd/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchFromGitHub, rustPackages, pkg-config, openssl
-, withALSA ? true, alsa-lib
-, withPulseAudio ? false, libpulseaudio
-, withPortAudio ? false, portaudio
-, withMpris ? false
+{ lib, stdenv, config, fetchFromGitHub, rustPackages, pkg-config, openssl
+, withALSA ? stdenv.isLinux, alsa-lib
+, withPulseAudio ? config.pulseaudio or stdenv.isLinux, libpulseaudio
+, withPortAudio ? stdenv.isDarwin, portaudio
+, withMpris ? stdenv.isLinux
 , withKeyring ? false
 , dbus
 }:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e010edf26b9..7b5dbfd53952 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31378,12 +31378,7 @@ with pkgs;
 
   spotify-cli-linux = callPackage ../applications/audio/spotify-cli-linux { };
 
-  spotifyd = callPackage ../applications/audio/spotifyd {
-    withALSA = stdenv.isLinux;
-    withPulseAudio = config.pulseaudio or stdenv.isLinux;
-    withPortAudio = stdenv.isDarwin;
-    withMpris = stdenv.isLinux;
-  };
+  spotifyd = callPackage ../applications/audio/spotifyd { };
 
   srain = callPackage ../applications/networking/irc/srain { };
 
