From: "chloe caruso" <git@paperclover.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: enable svt-av1 on aarch64
Date: Thu, 03 Jul 2025 17:50:11 +0000
Message-ID: <422165.patch.dc90cf833cab@nixpkgs.nixlore.dev>
In-Reply-To: <422165@nixpkgs.nixlore.dev>
References: <422165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422165/commits/dc90cf833cab31e0a477b03a39f0ea9773b235e3
X-GitHub-Login: small-angel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

support was added in svt-av1 in nov 2023.
see https://gitlab.com/AOMediaCodec/SVT-AV1/-/merge_requests/2135
---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 30f2240d2ca4..97ab716b819c 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -133,7 +133,7 @@
   withSrt ? withHeadlessDeps, # Secure Reliable Transport (SRT) protocol
   withSsh ? withHeadlessDeps, # SFTP protocol
   withSvg ? withFullDeps, # SVG protocol
-  withSvtav1 ? withHeadlessDeps && !stdenv.hostPlatform.isAarch64 && !stdenv.hostPlatform.isMinGW, # AV1 encoder/decoder (focused on speed and correctness)
+  withSvtav1 ? withHeadlessDeps && !stdenv.hostPlatform.isMinGW, # AV1 encoder/decoder (focused on speed and correctness)
   withTensorflow ? false, # Tensorflow dnn backend support (Increases closure size by ~390 MiB)
   withTheora ? withHeadlessDeps, # Theora encoder
   withTwolame ? withFullDeps, # MP2 encoding
