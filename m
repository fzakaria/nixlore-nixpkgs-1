From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: revert to electron_33
Date: Sun, 16 Feb 2025 08:21:08 +0000
Message-ID: <380991.c2661314861@nixpkgs.nixlore.dev>
In-Reply-To: <380991@nixpkgs.nixlore.dev>
References: <380991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380991#issuecomment-2661314861
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ImUrX can you please test the following diff. It fixes screenshare on Wayland/Sway in element-desktop (when forced to use -bin) for me.

```diff
diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 6864efed6579..234fa7971fc5 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -27,6 +27,11 @@
   pango,
   systemd,
   pciutils,
+  libnotify,
+  pipewire,
+  libsecret,
+  libpulseaudio,
+  speechd-minimal,
 }:
 
 version: hashes:
@@ -117,6 +122,11 @@ let
       pciutils
       stdenv.cc.cc
       systemd
+      libnotify
+      pipewire
+      libsecret
+      libpulseaudio
+      speechd-minimal
     ]
     ++ lib.optionals (lib.versionAtLeast version "9.0.0") [
       libdrm
```
