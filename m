From: "Frank Rosquin" <frank.rosquin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueman: add procps to buildInputs
Date: Thu, 13 Mar 2025 07:48:46 +0000
Message-ID: <389445.patch.9a41ff88e9dc@nixpkgs.nixlore.dev>
In-Reply-To: <389445@nixpkgs.nixlore.dev>
References: <389445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389445/commits/9a41ff88e9dc17f1211e457bfc07d11811ec41ec
X-GitHub-Login: cnf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #206676
---
 pkgs/by-name/bl/blueman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
index f4b2d5f36e4e..7a090a02da59 100644
--- a/pkgs/by-name/bl/blueman/package.nix
+++ b/pkgs/by-name/bl/blueman/package.nix
@@ -20,6 +20,7 @@
   networkmanager,
   withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
+  procps,
 }:
 
 let
@@ -52,6 +53,7 @@ stdenv.mkDerivation rec {
       librsvg
       adwaita-icon-theme
       networkmanager
+      procps
     ]
     ++ pythonPath
     ++ lib.optional withPulseAudio libpulseaudio;
