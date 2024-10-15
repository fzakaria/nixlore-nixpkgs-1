From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clfft: fix darwin build
Date: Tue, 15 Oct 2024 04:55:27 +0000
Message-ID: <348679.patch.b6dc649f3fbd@nixpkgs.nixlore.dev>
In-Reply-To: <348679@nixpkgs.nixlore.dev>
References: <348679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348679/commits/b6dc649f3fbda021398fdfe1113516fe73e9e786
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default to gcc on Darwin. There were no commits in a long time so no patches
are expected for the new Clang compatibility issue.
---
 pkgs/development/libraries/clfft/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/clfft/default.nix b/pkgs/development/libraries/clfft/default.nix
index 5843c1b1fcca..52ff8e4e0569 100644
--- a/pkgs/development/libraries/clfft/default.nix
+++ b/pkgs/development/libraries/clfft/default.nix
@@ -1,7 +1,8 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fftw, fftwFloat, boost, opencl-clhpp, ocl-icd, darwin }:
+{ lib, gccStdenv, fetchFromGitHub, cmake, fftw, fftwFloat, boost, opencl-clhpp, ocl-icd, darwin }:
 
 let
   inherit (darwin.apple_sdk.frameworks) OpenCL;
+  stdenv = gccStdenv;
 in
 stdenv.mkDerivation rec {
   pname = "clfft";
