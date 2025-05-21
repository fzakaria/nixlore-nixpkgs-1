From: "Denis A. Altoe Falqueto" <denisfalqueto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grandorgue: Use wrapGAppsHook3 to provide correct environment
Date: Wed, 21 May 2025 15:14:38 +0000
Message-ID: <409454.patch.d0cff692460f@nixpkgs.nixlore.dev>
In-Reply-To: <409454@nixpkgs.nixlore.dev>
References: <409454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409454/commits/d0cff692460f2dec0d71e72b2b7bc78b18cca59a
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That hook solves at least one problem when running GrandOrgue outside a
GTK desktop. That's related to GSettings directory not being configured.

Fixes NixOs/nixpkgs#397674
---
 pkgs/by-name/gr/grandorgue/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/grandorgue/package.nix b/pkgs/by-name/gr/grandorgue/package.nix
index 0c6e804aeceb..50cb8076b3c0 100644
--- a/pkgs/by-name/gr/grandorgue/package.nix
+++ b/pkgs/by-name/gr/grandorgue/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  wrapGAppsHook3,
   cmake,
   pkg-config,
   fftwFloat,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     imagemagick
     libicns
     makeWrapper
+    wrapGAppsHook3
   ];
 
   buildInputs =
