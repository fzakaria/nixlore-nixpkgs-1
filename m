From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webrtc-audio-processing_1: add loongarch64-linux support
Date: Tue, 29 Apr 2025 20:22:04 +0000
Message-ID: <402896.patch.9e00468d7c3e@nixpkgs.nixlore.dev>
In-Reply-To: <402896@nixpkgs.nixlore.dev>
References: <402896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402896/commits/9e00468d7c3e164b84485ed2b0ec64bb76d5e7c2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/webrtc-audio-processing/default.nix           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
index e2d51a9e6606..ccda7ac4af67 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/default.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/default.nix
@@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
       url = "https://git.alpinelinux.org/aports/plain/community/webrtc-audio-processing-1/0001-rtc_base-Include-stdint.h-to-fix-build-failures.patch?id=625e19c19972e69e034c0870a31b375833d1ab5d";
       hash = "sha256-9nI22SJoU0H3CzsPSAObtCFTadtvkzdnqIh6mxmUuds=";
     })
+    # Add loongarch64 support
+    (fetchurl {
+      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/0630fa25465530c0e7358f00016bdc812894f67f/community/webrtc-audio-processing-1/add-loongarch-support.patch";
+      hash = "sha256-Cn3KwKSSV/QJm1JW0pkEWB6OmeA0fRlVkiMU8OzXNzY=";
+    })
   ];
 
   outputs = [
@@ -62,6 +67,7 @@ stdenv.mkDerivation rec {
         (
           platforms.arm
           ++ platforms.aarch64
+          ++ platforms.loongarch64
           ++ platforms.mips
           ++ platforms.power
           ++ platforms.riscv
