From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: add soxr resampler support
Date: Mon, 23 Oct 2023 06:51:05 +0000
Message-ID: <262868.patch.a5446a5afe64@nixpkgs.nixlore.dev>
In-Reply-To: <262868@nixpkgs.nixlore.dev>
References: <262868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262868/commits/a5446a5afe647fa276c010baae9cd4b04e3deef1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 219e235433d51b682f8a34760aa6661f86609344)
---
 pkgs/servers/mpd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 2e5da9bacef3..7dfb6a98201d 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -9,7 +9,7 @@
 , audiofile, faad2, ffmpeg, flac, fluidsynth, game-music-emu
 , libmad, libmikmod, mpg123, libopus, libvorbis, lame
 # Filters
-, libsamplerate
+, libsamplerate, soxr
 # Outputs
 , alsa-lib, libjack2, libpulseaudio, libshout, pipewire
 # Misc
@@ -62,6 +62,7 @@ let
     lame          = [ lame ];
     # Filter plugins
     libsamplerate = [ libsamplerate ];
+    soxr          = [ soxr ];
     # Output plugins
     alsa          = [ alsa-lib ];
     jack          = [ libjack2 ];
