From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] bespokesynth: Add passthru.updateScript
Date: Mon, 23 Dec 2024 23:04:29 +0000
Message-ID: <367767.patch.0a3fd92de049@nixpkgs.nixlore.dev>
In-Reply-To: <367767@nixpkgs.nixlore.dev>
References: <367767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367767/commits/0a3fd92de049e5073d89cfaa8781f398179d633b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So updates can be sent automatically by r-ryantm, assuming that no other adjustments are needed to build it.
---
 pkgs/applications/audio/bespokesynth/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index ffa8f3ca7317..51d444bc8ff7 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchzip,
+  gitUpdater,
   cmake,
   pkg-config,
   ninja,
@@ -168,6 +169,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontPatchELF = true; # needed or nix will try to optimize the binary by removing "useless" rpath
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
   meta = {
     description = "Software modular synth with controllers support, scripting and VST";
     homepage = "https://www.bespokesynth.com/";
