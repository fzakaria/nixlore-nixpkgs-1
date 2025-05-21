From: "Denis A. Altoe Falqueto" <denisfalqueto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use wrapGAppsHook3 to provide correct environment for GrandOrgue
Date: Wed, 21 May 2025 14:33:42 +0000
Message-ID: <409435.patch.24c7ca4e7be9@nixpkgs.nixlore.dev>
In-Reply-To: <409435@nixpkgs.nixlore.dev>
References: <409435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409435/commits/24c7ca4e7be9cb6903ae024a88a9183563d444f3
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That hook solves at least one problema when running GrandOrgue outside a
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
