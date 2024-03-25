From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] unbound: fix manual phase-running
Date: Mon, 25 Mar 2024 23:26:23 +0000
Message-ID: <299045.patch.6c92f004c924@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/6c92f004c92475ead3dbfa8ebdfa37238be8c30b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Call `genericBuild` with `phases` specified to run specific phases.
- Don't assume if a phase is a Bash variable or a Bash function.
---
 pkgs/tools/networking/unbound/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index 617f5f03f1c3..d6560894f211 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -166,12 +166,11 @@ stdenv.mkDerivation (finalAttrs: {
     # This avoids gnutls.out -> unbound.lib -> lib.getLib openssl.
     ''
       configureFlags="$configureFlags --with-nettle=${nettle.dev} --with-libunbound-only"
-      configurePhase
-      buildPhase
-      if [ -n "$doCheck" ]; then
-          checkPhase
-      fi
-      installPhase
+      # Run from preConfigurephases to installPhase
+      phases="''${preConfigurePhases[*]-} configurePhase \
+        ''${preBuildPhases[*]-} buildPhase checkPhase \
+        ''${preInstallPhases[*]-} installPhase" \
+        genericBuild
     ''
   # get rid of runtime dependencies on $dev outputs
   + ''substituteInPlace "$lib/lib/libunbound.la" ''
