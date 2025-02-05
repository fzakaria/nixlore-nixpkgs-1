From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] rt-tests: 2.8 -> 2.9, fix build w/ glibc-2.42
Date: Wed, 05 Feb 2025 08:58:26 +0000
Message-ID: <379542.patch.1efc1c0d0260@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542/commits/1efc1c0d02609e23f090dff7a03ef0ae70cd3c83
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/317799900

This turns of a warning about a potential format overflow, but I
consider it sufficiently unlikely to have enough threads[1] such that
this actually causes an overflow.

[1] https://git.kernel.org/pub/scm/utils/rt-tests/rt-tests.git/tree/src/pmqtest/pmqtest.c#n546
---
 pkgs/by-name/rt/rt-tests/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rt-tests/package.nix b/pkgs/by-name/rt/rt-tests/package.nix
index c9f78c1fe6bd..6d0b3036e094 100644
--- a/pkgs/by-name/rt/rt-tests/package.nix
+++ b/pkgs/by-name/rt/rt-tests/package.nix
@@ -9,13 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "rt-tests";
-  version = "2.8";
+  version = "2.9";
 
   src = fetchurl {
     url = "https://git.kernel.org/pub/scm/utils/rt-tests/rt-tests.git/snapshot/${pname}-${version}.tar.gz";
-    sha256 = "sha256-iBpd7K9VpvUH5wXBKypyQl8NAHN3Om5/PcoJ8RH37mI=";
+    sha256 = "sha256-Zmb0RqGvS4bHy+6Krs3of1WUWOqJMOH0FHAXIqlteys=";
   };
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-overflow";
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
     numactl
