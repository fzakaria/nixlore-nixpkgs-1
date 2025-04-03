From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jemalloc: keep VERSION in header file
Date: Thu, 03 Apr 2025 07:53:12 +0000
Message-ID: <395689.patch.d45431efa78e@nixpkgs.nixlore.dev>
In-Reply-To: <395689@nixpkgs.nixlore.dev>
References: <395689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395689/commits/d45431efa78eefb1a3bee986386e9dbf0c5f6fc2
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix the recently-introduced regression in
https://github.com/NixOS/nixpkgs/pull/393724
---
 pkgs/development/libraries/jemalloc/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index 5700ca81ceb2..da833969e67f 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
 
   configureFlags =
     [
+      "--with-version=${version}-0-g0000000000000000000000000000000000000000"
       "--with-lg-vaddr=${with stdenv.hostPlatform; toString (if isILP32 then 32 else parsed.cpu.bits)}"
     ]
     # see the comment on stripPrefix
@@ -85,6 +86,11 @@ stdenv.mkDerivation rec {
   # Tries to link test binaries binaries dynamically and fails
   doCheck = !stdenv.hostPlatform.isStatic;
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    ! grep missing_version_try_git_fetch_tags $out/include/jemalloc/jemalloc.h
+  '';
+
   # Parallel builds break reproducibility.
   enableParallelBuilding = false;
 
