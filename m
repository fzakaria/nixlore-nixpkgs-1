From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: Add missing dependency on linuxHeaders
Date: Tue, 05 Mar 2024 16:07:47 +0000
Message-ID: <293533.patch.bfd1bf08a595@nixpkgs.nixlore.dev>
In-Reply-To: <293533@nixpkgs.nixlore.dev>
References: <293533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293533/commits/bfd1bf08a595feddb7eee90875e2a5d715deafe0
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux kernel headers are used for the vulkan and v4l2 spa plugins.
vulkan: https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/1.0.3/spa/plugins/vulkan/meson.build?ref_type=tags#L11-12
v4l2: https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/1.0.3/spa/plugins/meson.build?ref_type=tags#L47
---
 pkgs/development/libraries/pipewire/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 1bb8e747cd06..f2dae8fa1518 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -16,6 +16,7 @@
 , alsa-lib
 , libjack2
 , libusb1
+, linuxHeaders
 , udev
 , libsndfile
 , vulkanSupport ? true
@@ -122,6 +123,7 @@ stdenv.mkDerivation(finalAttrs: {
     libusb1
     libselinux
     libsndfile
+    linuxHeaders
     lilv
     ncurses
     readline
