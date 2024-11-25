From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnugrep: enable tests on x64 darwin
Date: Mon, 25 Nov 2024 20:35:25 +0000
Message-ID: <359106.patch.4e5f61bbb4d7@nixpkgs.nixlore.dev>
In-Reply-To: <359106@nixpkgs.nixlore.dev>
References: <359106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359106/commits/4e5f61bbb4d7c76964f2563d4c3dbe63c0118d99
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable one test, stack-overflow, which fails on rosetta2 and enable
the rest.
---
 pkgs/tools/text/gnugrep/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index bbb876703f2b..875593634372 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -16,12 +16,19 @@ stdenv.mkDerivation {
     hash = "sha256-HbKu3eidDepCsW2VKPiUyNFdrk4ZC1muzHj1qVEnbqs=";
   };
 
+  postPatch = let
+    isX64Darwin = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
+  in
   # Some gnulib tests fail
   # - on Musl: https://github.com/NixOS/nixpkgs/pull/228714
   # - on x86_64-darwin: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1576826330
-  postPatch = if stdenv.hostPlatform.isMusl || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) then ''
+  lib.optionalString (stdenv.hostPlatform.isMusl || isX64Darwin) ''
     sed -i 's:gnulib-tests::g' Makefile.in
-  '' else null;
+  ''
+  # x86_64-darwin: fails 'stack-overflow' tests on Rosetta 2 emulator
+  + lib.optionalString isX64Darwin ''
+    sed -i 1a'exit 0' tests/stack-overflow
+  '';
 
   nativeCheckInputs = [ perl glibcLocales ];
   outputs = [ "out" "info" ]; # the man pages are rather small
@@ -31,8 +38,9 @@ stdenv.mkDerivation {
 
   # cygwin: FAIL: multibyte-white-space
   # freebsd: FAIL mb-non-UTF8-performance
-  # x86_64-darwin: fails 'stack-overflow' tests on Rosetta 2 emulator
-  doCheck = !stdenv.hostPlatform.isCygwin && !stdenv.hostPlatform.isFreeBSD && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) && !stdenv.buildPlatform.isRiscV64;
+  doCheck = !stdenv.hostPlatform.isCygwin
+    && !stdenv.hostPlatform.isFreeBSD
+    && !stdenv.buildPlatform.isRiscV64;
 
   # On macOS, force use of mkdir -p, since Grep's fallback
   # (./install-sh) is broken.
