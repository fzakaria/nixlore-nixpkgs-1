From: "ingenieroariel" <ingenieroairel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] arcan: 0.6.2.1 -> 0.7-pre
Date: Sun, 15 Oct 2023 20:39:17 +0000
Message-ID: <261273.patch.fb70ace1b5d6@nixpkgs.nixlore.dev>
In-Reply-To: <261273@nixpkgs.nixlore.dev>
References: <261273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261273/commits/fb70ace1b5d690f374ed72743baa4ccc0d1aaae4
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS is pegged to a version that is now one year old. I have verified the proposed pre-release works on Linux x86_64 and aarch64 with durden,
pipeworld and several custom arcan appls.

This version is used by upstream devs as a daily driver and provides the following improvements over 0.6.2.1

Lua
inbound events now have a 'frame' tag for pairing with verbose-frame notification
util:random_interval(low,high) added for CSPRNG non-biased interval RNG
util:random_bytes(len) added for CSPRNG byte string
target_input long messages are now marked as multipart
convey tui/tpack state in resize events
target_anchorhint added for informing clients about positioning and hierarchy
video_displaymode expose eotf / coordinates for primaries and contents light levels
open_nonblock can now adopt an existing iostream into a target vid
input_remap_translation overloaded form for serializing backing keymap
clockreq no longer forwarded for frameserver event handler
image_metadata added for annotating a vid used when streaming/sharing/scanout HDR contents
functions creating files now apply a separate WRITEMASK (split from USERMASK)

Core
respect border attribute in text rasteriser
added frame_id to external events that pairs with shmif-SIGVID signals
optional tracy build for profiling (-DENABLE_TRACY)
frameserver clock(stepframe) event handling extended (see shmif)

Tui
nbio asynch type confusion fix (function becomes pcall:userdata)
nbio close without explicit flush
dock subtype exposed for bar/tray like integration
add 'swallow' request for new windows
cursor(caret) style and color override controls
readline: add completion style control (border)
readline: allow attached popup to replace in-band completion
readline: history traversal early-stop fixed
fixes for screencopy on proxy window
refactored deprecated tsm-screen away out of tui (1/2)

Net
allow h264 passthrough, sidestepping local encode
re-add afsrv_net, have it support directory, source and sink access modes.
split a12:// into a12:// and a12s:// ARCAN_CONNPATH with the former permitting connecting to unknowns
add interactive accept/reject/trust for arcan-net use
reserve 'outbound' domain for interactively added outbound keys
enforce domain separation for allowed pubkeys
directory mode now splits out into sandboxed worker processes
directory mode can now specify permissions per tag-group
directory mode dynamic push appl from client with permission
directory mode notification of appl updates and sources coming / leaving
directory mode registration of dynamic sinks
directory mode sourcing dynamic sinks (sink-inbound only)

Terminal
SGR reset fix, add CNL / CPL
Add interp=st for suckless terminal based state machine

Platform
paths: prioritise _APPL_TEMP over _APPL in load order
audio: engine audio split out into platform bit
audio: stub platform added
egl-dri: evict streams
egl-dri: default to atomic over legacy
egl-dri: retain device tracking for unmapped display
egl-dri: add hdr infoframe metadata to platform

Shmif
add audio only- segment type
wire up ext venc resize for compressed video passthrough
extend hdr vsub with more metadata
dropped unused rhints and rename hdr16f (version bump)
CLOCKREQ extended with options for latching to specific msc/vblank events

Decode
defer REGISTER until proto argument has been parsed, let text register as TUI
libuvc path now uses FFMPEG for h264 and mjpeg
Package / Build
console: added binding for shutdown
builtin/mouse: bugfixes to two-sample mode
---
 pkgs/desktops/arcan/arcan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
index 22c214728f2b..71b3c353a591 100644
--- a/pkgs/desktops/arcan/arcan/default.nix
+++ b/pkgs/desktops/arcan/arcan/default.nix
@@ -58,13 +58,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "arcan" + lib.optionalString useStaticOpenAL "-static-openal";
-  version = "0.6.2.1";
+  version = "0.7-pre";
 
   src = fetchFromGitHub {
     owner = "letoram";
     repo = "arcan";
-    rev = finalAttrs.version;
-    hash = "sha256-7H3fVSsW5VANLqwhykY+Q53fPjz65utaGksh/OpZnJM=";
+    rev = "f6a8eb6b0b6276a0ec3e162072681f236194ba33";
+    hash = "sha256-k/+mbJZc4lSaOejIQBytjpA9kOPIOaCuFGGoY+8PaFs=";
   };
 
   nativeBuildInputs = [
