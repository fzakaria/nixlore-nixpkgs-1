From: "Korrat" <korrat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardour_7: fix dependencies
Date: Fri, 03 Jan 2025 15:31:22 +0000
Message-ID: <370642.patch.a28c17dc23e3@nixpkgs.nixlore.dev>
In-Reply-To: <370642@nixpkgs.nixlore.dev>
References: <370642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370642/commits/a28c17dc23e35ac45150715e3bba56b08717a272
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ardour_7` had an outdated dependency on `librdf_raptor`, which this
patch removes in favour of propagated build inputs from `librdf_rasqual`.

Also adds a patch, to avoid a build failure due to a newly added overload
in `boost` 1.85.
---
 pkgs/applications/audio/ardour/7.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/ardour/7.nix b/pkgs/applications/audio/ardour/7.nix
index fc0ba8e7a955..66be0adf0de9 100644
--- a/pkgs/applications/audio/ardour/7.nix
+++ b/pkgs/applications/audio/ardour/7.nix
@@ -28,7 +28,6 @@
   liblo,
   libogg,
   libpulseaudio,
-  librdf_raptor,
   librdf_rasqal,
   libsamplerate,
   libsigcxx,
@@ -94,6 +93,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/Ardour/ardour/commit/338cd09a4aa1b36b8095dfc14ab534395f9a4a92.patch?full_index=1";
       hash = "sha256-AvV4aLdkfrxPkE4NX2ETSagq4GjEC+sHCEqdcYvL+CY=";
     })
+
+    # Fix build with boost >= 1.85
+    (fetchpatch {
+      url = "https://github.com/Ardour/ardour/commit/f94bde59d740d65e67c5cd13af4d7ea51453aeaa.patch";
+      hash = "sha256-dGRjkdF3REkANytDR17wIh8J2+AcLFmV4tKZied/OZg=";
+    })
   ];
 
   # Ardour's wscript requires git revision and date to be available.
@@ -139,7 +144,6 @@ stdenv.mkDerivation rec {
       liblo
       libogg
       libpulseaudio
-      librdf_raptor
       librdf_rasqal
       libsamplerate
       libsigcxx
