From: "importantblimp" <20533356+importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrpp: 1.1.0 -> 1.2.1
Date: Sun, 29 Jun 2025 06:30:59 +0000
Message-ID: <420930.patch.8945102f1322@nixpkgs.nixlore.dev>
In-Reply-To: <420930@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930/commits/8945102f1322d205ff269f6d5cf5e3457d8b5c2e
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ARM MacOS build has a few bugs (non-exhaustive) for version 1.2.1:
https://github.com/AlexandreRouma/SDRPlusPlus/issues/1667
https://github.com/AlexandreRouma/SDRPlusPlus/issues/1638
https://github.com/AlexandreRouma/SDRPlusPlus/issues/1431
---
 pkgs/by-name/sd/sdrpp/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
index 847fea651aae..fb15b5868dd9 100644
--- a/pkgs/by-name/sd/sdrpp/package.nix
+++ b/pkgs/by-name/sd/sdrpp/package.nix
@@ -69,15 +69,16 @@ stdenv.mkDerivation rec {
   # SDR++ uses a rolling release model.
   # Choose a git hash from head and use the date from that commit as
   # version qualifier
-  git_hash = "27ab5bf3c194169ddf60ca312723fce96149cc8e";
-  git_date = "2024-01-22";
-  version = "1.1.0-unstable-" + git_date;
+  git_hash = "981f53aa4ed3408018cc7e32eb0b639d80ed9aa6";
+  git_date = "2025-09-05";
+  version_number = "1.2.1";
+  version = "${version_number}-unstable-" + git_date;
 
   src = fetchFromGitHub {
     owner = "AlexandreRouma";
     repo = "SDRPlusPlus";
     rev = git_hash;
-    hash = "sha256-R4xWeqdHEAaje37VQaGlg+L2iYIOH4tXMHvZkZq4SDU=";
+    hash = "sha256-zO3p8vdkjGQe9yrJzOdpjWoQJrwd7Vsss62J0jK4p7E=";
   };
 
   patches = [ ./runtime-prefix.patch ];
@@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
       --replace "codec2.h" "codec2/codec2.h"
     # Since the __TIME_ and __DATE__ is canonicalized in the build,
     # use our qualified version shown in the programs window title.
-    substituteInPlace core/src/version.h --replace "1.1.0" "$version"
+    substituteInPlace core/src/version.h --replace-fail "${version_number}" "$version"
   '';
 
   nativeBuildInputs = [
@@ -167,10 +168,6 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "OPT_BUILD_SCANNER" scanner)
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-fpermissive";
-
-  hardeningDisable = lib.optional stdenv.cc.isClang "format";
-
   meta = with lib; {
     description = "Cross-Platform SDR Software";
     homepage = "https://github.com/AlexandreRouma/SDRPlusPlus";
@@ -178,5 +175,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ sikmir ];
     mainProgram = "sdrpp";
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
 }
