From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] box86: Fix updateScript
Date: Tue, 30 Jul 2024 15:33:05 +0000
Message-ID: <331104.patch.793e6d9a1812@nixpkgs.nixlore.dev>
In-Reply-To: <331104@nixpkgs.nixlore.dev>
References: <331104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331104/commits/793e6d9a1812c60b71d6ba38502bbd5a1ed747c0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need gitUpdater from buildPackages, otherwise it tries to cross-compile some things that are broken on cross (pycparser, Nix)
---
 pkgs/applications/emulators/box86/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/box86/default.nix b/pkgs/applications/emulators/box86/default.nix
index 961188b2df8d..d5db0f3d4966 100644
--- a/pkgs/applications/emulators/box86/default.nix
+++ b/pkgs/applications/emulators/box86/default.nix
@@ -1,8 +1,8 @@
 {
+  buildPackages,
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
   cmake,
   python3,
   withDynarec ? stdenv.hostPlatform.isAarch32,
@@ -71,7 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { rev-prefix = "v"; };
+    # gitUpdater for local system, otherwise we're cross-compiling gitUpdater
+    updateScript = buildPackages.gitUpdater { rev-prefix = "v"; };
     tests.hello =
       runCommand "box86-test-hello" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
         # There is no actual "Hello, world!" with any of the logging enabled, and with all logging disabled it's hard to
