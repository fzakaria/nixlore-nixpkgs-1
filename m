From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spotify-player: fix x86_64-darwin
Date: Sun, 17 Nov 2024 16:21:08 +0000
Message-ID: <356750.patch.46e0741208d3@nixpkgs.nixlore.dev>
In-Reply-To: <356750@nixpkgs.nixlore.dev>
References: <356750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356750/commits/46e0741208d3322505f54d70ae2d720494804833
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6fe1904e43a0bd3fbb5c5e4b7c231dc8654b37b5)
---
 pkgs/by-name/sp/spotify-player/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spotify-player/package.nix b/pkgs/by-name/sp/spotify-player/package.nix
index 782a69865408..55776515e809 100644
--- a/pkgs/by-name/sp/spotify-player/package.nix
+++ b/pkgs/by-name/sp/spotify-player/package.nix
@@ -15,6 +15,7 @@
   dbus,
   fontconfig,
   libsixel,
+  apple-sdk_11,
 
   # build options
   withStreaming ? true,
@@ -74,6 +75,9 @@ rustPlatform.buildRustPackage rec {
       dbus
       fontconfig
     ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11 # can be removed once x86_64-darwin defaults to a newer SDK
+    ]
     ++ lib.optionals withSixel [ libsixel ]
     ++ lib.optionals (withAudioBackend == "alsa") [ alsa-lib ]
     ++ lib.optionals (withAudioBackend == "pulseaudio") [ libpulseaudio ]
