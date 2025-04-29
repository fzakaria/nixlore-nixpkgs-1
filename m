From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] webrtc-audio-processing: remove bigEndian from badPlatforms
Date: Tue, 29 Apr 2025 10:01:48 +0000
Message-ID: <402787.patch.49fcd62de5d8@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787/commits/49fcd62de5d888b201bf6c648ad842dc948c7fc5
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webrtc-audio-processing/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
index 8f8a8c9ff2f9..36f9363664de 100644
--- a/pkgs/by-name/we/webrtc-audio-processing/package.nix
+++ b/pkgs/by-name/we/webrtc-audio-processing/package.nix
@@ -48,8 +48,5 @@ stdenv.mkDerivation (finalAttrs: {
         (arm ++ aarch64 ++ mips ++ power ++ riscv ++ x86 ++ loongarch64)
         # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
         (linux ++ windows ++ freebsd ++ netbsd ++ openbsd ++ darwin);
-    # BE platforms are unsupported
-    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
-    badPlatforms = lib.platforms.bigEndian;
   };
 })
