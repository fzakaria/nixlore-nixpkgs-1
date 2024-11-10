From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] ffmpeg: enable placebo
Date: Sun, 10 Nov 2024 10:11:05 +0000
Message-ID: <354958.patch.82491b19eb97@nixpkgs.nixlore.dev>
In-Reply-To: <354958@nixpkgs.nixlore.dev>
References: <354958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354958/commits/82491b19eb9705fa20a01cf7f83988fb74fe78e0
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/0g381zbwph4i1xwr3r0jjgl3ld22ay9y-ffmpeg-7.1-bin	 771250848
/nix/store/p9pnzdynjr2g6rxgrbinljsxanzc5vh5-ffmpeg-7.1-bin	 795740304

With a bigger closure containing gtk4 which would be quite basic for any headed
setup:

    nix-build --expr 'with import ./. { }; buildEnv { name = "foo"; paths = [ ffmpeg gtk4 ]; }'

/nix/store/br81b18qsqa9pyd6xm03x1dh2h7mgs4r-foo	 967359472
/nix/store/f34hzrcm58y1kzrkc1bkwrip79f2yrc6-foo	 991848928

That's still the same kind of increase and it stems from shaderc and libdovi,
both of which aren't used in typical desktop packages.

The only users who would be unaffected by this closure size increase are those
who already use libplacebo through the popular video player `mpv`.
---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 865dd20bb72c..7a75e9cc07fb 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -95,7 +95,7 @@
 , withOpenjpeg ? withHeadlessDeps # JPEG 2000 de/encoder
 , withOpenmpt ? withHeadlessDeps # Tracked music files decoder
 , withOpus ? withHeadlessDeps # Opus de/encoder
-, withPlacebo ? withFullDeps && !stdenv.hostPlatform.isDarwin # libplacebo video processing library
+, withPlacebo ? withSmallDeps && !stdenv.hostPlatform.isDarwin # libplacebo video processing library
 , withPulse ? withSmallDeps && stdenv.hostPlatform.isLinux # Pulseaudio input support
 , withQrencode ? withFullDeps && lib.versionAtLeast version "7" # QR encode generation
 , withQuirc ? withFullDeps && lib.versionAtLeast version "7" # QR decoding
