From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] missing alsa gate
Date: Fri, 17 May 2024 12:01:33 +0000
Message-ID: <312432.patch.1dd2070badb1@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/1dd2070badb1043c4e5f68496a4fe4df322c6848
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin eval works now
---
 pkgs/development/libraries/ffmpeg/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index fa5ca1c59458..60b0aa26e93d 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -392,7 +392,10 @@ let
           stripping = { gate = false; };
 
           # Feature flags
-          alsa = { packages = { inherit alsa-lib; }; };
+          alsa = {
+            gate = stdenv.isLinux;
+            packages = { inherit alsa-lib; };
+          };
           aom = {
             variant = full;
             packages = { inherit libaom; };
