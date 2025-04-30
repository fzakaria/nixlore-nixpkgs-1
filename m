From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: fix platform-based condition
Date: Wed, 30 Apr 2025 16:53:50 +0000
Message-ID: <403106.patch.9de82e992cd9@nixpkgs.nixlore.dev>
In-Reply-To: <403106@nixpkgs.nixlore.dev>
References: <403106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403106/commits/9de82e992cd9b5b09941f8e46c75adc3b024e3b8
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current condition `stdenv.hostPlatform == "x86_64-linux"` will never
be true, because `stdenv.hostPlatform` is not a string.

The intent is to use `rocmPackages.clr` only where clang-rocm can run,
which is only on x86_64-linux.

We can't use `lib.meta.availableOn` for `rocmPackages.clr` because it
only checks `meta.platform` for the package, but not for its transitive
dependencies that are unavailable.
---
 pkgs/by-name/fr/frigate/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index eaf2fe1b630a..8e7178f285b0 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -88,7 +88,8 @@ python.pkgs.buildPythonApplication rec {
         --replace-fail "/usr/local/lib/vec0" "${lib.getLib sqlite-vec}/lib/vec0${stdenv.hostPlatform.extensions.sharedLibrary}"
 
     ''
-    + lib.optionalString (stdenv.hostPlatform == "x86_64-linux") ''
+    # clang-rocm, provided by `rocmPackages.clr`, only works on x86_64-linux specifically
+    + lib.optionalString (with stdenv.hostPlatform; isx86_64 && isLinux) ''
       substituteInPlace frigate/detectors/plugins/rocm.py \
         --replace-fail "/opt/rocm/bin/rocminfo" "rocminfo" \
         --replace-fail "/opt/rocm/lib" "${rocmPackages.clr}/lib"
