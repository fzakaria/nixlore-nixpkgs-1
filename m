From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webrtc-audio-processing: fix build with gcc15
Date: Thu, 03 Jul 2025 07:29:57 +0000
Message-ID: <421991.patch.a72921d891d6@nixpkgs.nixlore.dev>
In-Reply-To: <421991@nixpkgs.nixlore.dev>
References: <421991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421991/commits/a72921d891d65a187b6e63eff51d851014eb4bad
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webrtc-audio-processing/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
index 285d8a5c1e35..a2eaaabd2105 100644
--- a/pkgs/by-name/we/webrtc-audio-processing/package.nix
+++ b/pkgs/by-name/we/webrtc-audio-processing/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   abseil-cpp,
   meson,
   ninja,
@@ -21,6 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YR4ELukJgHMbfe80H+r8OiaZUCAqefGXmVOaTVVgOqA=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/commit/e9c78dc4712fa6362b0c839ad57b6b46dce1ba83.patch";
+      hash = "sha256-QXOtya7RA0UTV9VK4qpql5D8QcOKAn6qURZvPpWT+vg=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
