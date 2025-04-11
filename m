From: "Denis A. Altoe Falqueto" <denisfalqueto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Use wrapGAppsHook3 to provide correct environment for GrandOrgue
Date: Fri, 11 Apr 2025 12:28:54 +0000
Message-ID: <397927.patch.9f83f506fbf7@nixpkgs.nixlore.dev>
In-Reply-To: <397927@nixpkgs.nixlore.dev>
References: <397927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397927/commits/9f83f506fbf70e22881b558206f6f4342f72ea2c
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That hook solves at least one problema when running GrandOrgue outside a
GTK desktop. That's related to GSettings directory not being configured.

Fixes NixOs/nixpkgs#397674
---
 pkgs/applications/audio/grandorgue/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/grandorgue/default.nix b/pkgs/applications/audio/grandorgue/default.nix
index e31dbbed38b2..25e797875e18 100644
--- a/pkgs/applications/audio/grandorgue/default.nix
+++ b/pkgs/applications/audio/grandorgue/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  wrapGAppsHook3,
   cmake,
   pkg-config,
   fftwFloat,
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
     imagemagick
     libicns
     makeWrapper
+    wrapGAppsHook3
   ];
 
   buildInputs =
