From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webrtc-audio-processing: backport `gcc-15` build fix
Date: Thu, 03 Jul 2025 20:43:01 +0000
Message-ID: <422207.patch.30d1793345b9@nixpkgs.nixlore.dev>
In-Reply-To: <422207@nixpkgs.nixlore.dev>
References: <422207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422207/commits/30d1793345b9d4239573613edf810072265de8f1
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build against `gcc-15` fails as:

    $ nix build --impure --expr 'with import ./. {}; webrtc-audio-processing.override { stdenv = gcc15Stdenv; }'
    ...
    In file included from ../webrtc/rtc_base/event_tracer.cc:15:
    ../webrtc/rtc_base/trace_event.h:202:18: error: 'uint8_t' does not name a type
      202 | static constexpr uint8_t TRACE_EVENT_SCOPE_GLOBAL = 0u << 2;
          |                  ^~~~~~~
---
 pkgs/by-name/we/webrtc-audio-processing/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
index 285d8a5c1e35..596887f5b419 100644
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
@@ -21,6 +22,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YR4ELukJgHMbfe80H+r8OiaZUCAqefGXmVOaTVVgOqA=";
   };
 
+  patches = [
+    # Fix the build against gcc-15:
+    #   https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/merge_requests/58
+    # TODO: drop with a next release.
+    (fetchpatch {
+      name = "gcc-15.patch";
+      url = "https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/commit/e9c78dc4712fa6362b0c839ad57b6b46dce1ba83.patch";
+      hash = "sha256-QXOtya7RA0UTV9VK4qpql5D8QcOKAn6qURZvPpWT+vg=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
