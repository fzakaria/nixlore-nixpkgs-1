From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webrtc-audio-processing: fix build
Date: Thu, 03 Jul 2025 07:57:53 +0000
Message-ID: <422001.patch.f032128c0b2e@nixpkgs.nixlore.dev>
In-Reply-To: <422001@nixpkgs.nixlore.dev>
References: <422001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422001/commits/f032128c0b2edcd0e1dd755136f1cd79734ff43b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webrtc-audio-processing/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
index 285d8a5c1e35..6e5bde96f1a1 100644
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
@@ -21,6 +22,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YR4ELukJgHMbfe80H+r8OiaZUCAqefGXmVOaTVVgOqA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "missing-include.patch";
+      url = "https://webrtc.googlesource.com/src/+/168090b0748301239627959e2d831fb05eba65f6%5E%21/?format=TEXT";
+      decode = "base64 -d";
+      extraPrefix = "webrtc/";
+      includes = [ "webrtc/rtc_base/trace_event.h" ];
+      stripLen = 1;
+      hash = "sha256-4KZxr18QGS1Zz0CuE2MRk+ftIqSNDPxaIMX95HIFySE=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
