From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] nixosTest: Use memoized pkgsLinux
Date: Sat, 20 Jan 2024 19:31:24 +0000
Message-ID: <282401.patch.2ef8ac2416f3@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/2ef8ac2416f3013bb3837f7f7a3ae03e2013c102
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves the previously introduced evaluation performance
regression when evaluating multiple tests at once.
---
 pkgs/build-support/testers/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index da537a0f915b..992acdc6fb95 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, buildPackages, lib, callPackage, runCommand, stdenv, substituteAll, testers }:
+{ pkgs, pkgsLinux, buildPackages, lib, callPackage, runCommand, stdenv, substituteAll, testers }:
 # Documentation is in doc/builders/testers.chapter.md
 {
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailure
@@ -123,12 +123,7 @@
           inherit pkgs;
           extraConfigurations = [(
             { lib, ... }: {
-              config.nixpkgs.pkgs = lib.mkDefault (
-                import pkgs.path {
-                  inherit (pkgs) config overlays;
-                  system = stdenv.hostPlatform.parsed.cpu.name + "-linux";
-                }
-              );
+              config.nixpkgs.pkgs = lib.mkDefault pkgsLinux;
             }
           )];
         });
