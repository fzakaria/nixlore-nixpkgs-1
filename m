From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] spotifyd: fix build on darwin
Date: Wed, 26 Mar 2025 21:09:51 +0000
Message-ID: <393510.patch.5a1761150222@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/5a1761150222c82b4198cafdbf7001aaf093f4ff
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/292251532
https://hydra.nixos.org/build/292251536
(cherry picked from commit cb26bef2825aced777f736ea675886c9478f7e85)
---
 pkgs/by-name/sp/spotifyd/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index 7dc6781cfc15..28d036df75be 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   config,
   alsa-lib,
+  apple-sdk_11,
   cmake,
   dbus,
   fetchFromGitHub,
@@ -43,7 +44,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
+    lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
     # The `dbus_mpris` feature works on other platforms, but only requires `dbus` on Linux
     ++ lib.optional (withMpris && stdenv.hostPlatform.isLinux) dbus
     ++ lib.optional (withALSA || withJack) alsa-lib
@@ -62,6 +64,13 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optional withPortAudio "portaudio_backend"
     ++ lib.optional withPulseAudio "pulseaudio_backend";
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # `assertion failed: shell.is_some()`
+    # Internally it's trying to query the user's shell through `dscl`. This is bad
+    # https://github.com/Spotifyd/spotifyd/blob/8777c67988508d3623d3f6b81c9379fb071ac7dd/src/utils.rs#L45-L47
+    "--skip=utils::tests::test_ffi_discovery"
+  ];
+
   passthru = {
     tests.version = testers.testVersion { package = spotifyd; };
     updateScript = nix-update-script { };
