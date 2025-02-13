From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xz: run autoreconfHook on OpenBSD
Date: Thu, 13 Feb 2025 01:33:28 +0000
Message-ID: <381625.patch.598aa1f95454@nixpkgs.nixlore.dev>
In-Reply-To: <381625@nixpkgs.nixlore.dev>
References: <381625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381625/commits/598aa1f95454c62d8f3f5d088834cbf8b36903a5
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cannot be made unconditional as it causes infinite recursion, but
the old libtool being used messes up the distribution of OpenBSD shared
libraries.
---
 pkgs/tools/compression/xz/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
index 658e8d8216a8..74d8e9b85423 100644
--- a/pkgs/tools/compression/xz/default.nix
+++ b/pkgs/tools/compression/xz/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
   enableStatic ? stdenv.hostPlatform.isStatic,
   writeScript,
   testers,
@@ -37,6 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
   doCheck = true;
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isOpenBSD [
+    autoreconfHook
+  ];
+
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
   # necessary for FreeBSD code path in configure
   postPatch = ''
