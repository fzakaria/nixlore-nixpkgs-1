From: "Korrat" <korrat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardour: switch to librdf_raptor2
Date: Sun, 29 Dec 2024 09:26:35 +0000
Message-ID: <369048.patch.95cafc46cc55@nixpkgs.nixlore.dev>
In-Reply-To: <369048@nixpkgs.nixlore.dev>
References: <369048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369048/commits/95cafc46cc55a84fe3f7b02f45591fd74eea6634
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since both lrdf and librdf_rasqal propagate librdf_raptor2, this patch
removes the direct dependency.
---
 pkgs/applications/audio/ardour/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index b81b3a1283d3..f923356b5604 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -29,7 +29,6 @@
 , libltc
 , libogg
 , libpulseaudio
-, librdf_raptor
 , librdf_rasqal
 , libsamplerate
 , libsigcxx
@@ -133,7 +132,6 @@ stdenv.mkDerivation rec {
     libltc
     libogg
     libpulseaudio
-    librdf_raptor
     librdf_rasqal
     libsamplerate
     libsigcxx
