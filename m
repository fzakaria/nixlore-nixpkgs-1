From: "Korrat" <korrat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-visualiser: use propagated build inputs
Date: Fri, 03 Jan 2025 12:31:20 +0000
Message-ID: <370573.patch.c4a76fc3012d@nixpkgs.nixlore.dev>
In-Reply-To: <370573@nixpkgs.nixlore.dev>
References: <370573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370573/commits/c4a76fc3012da7e17db0487efbbfacb8458858db
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nixpkgs switching to gcc 14 in stdenv recently, the newly enabled-
by-default `-Wincompatible-pointer-types` causes a build failure for
`sonic-visualiser`. This is due to a dependency on an outdated
`librdf_raptor` instead of the current `librdf_raptor`.

This patch removes the explicit dependency on `librdf_raptor` and
`librdf_rasqal` in favor of propagated build inputs from `redland`.
---
 pkgs/applications/audio/sonic-visualiser/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/audio/sonic-visualiser/default.nix b/pkgs/applications/audio/sonic-visualiser/default.nix
index 8f6a6e6f4cc7..636b902520d1 100644
--- a/pkgs/applications/audio/sonic-visualiser/default.nix
+++ b/pkgs/applications/audio/sonic-visualiser/default.nix
@@ -12,8 +12,6 @@
   liblo,
   libmad,
   lrdf,
-  librdf_raptor,
-  librdf_rasqal,
   libsamplerate,
   libsndfile,
   pkg-config,
@@ -65,8 +63,6 @@ stdenv.mkDerivation rec {
     libsamplerate
     vamp-plugin-sdk
     alsa-lib
-    librdf_raptor
-    librdf_rasqal
     redland
     serd
     sord
