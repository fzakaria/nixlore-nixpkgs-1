From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] WIP: init stdenv.makeDerivationArgument
Date: Mon, 11 Mar 2024 20:11:23 +0000
Message-ID: <295105.patch.26dbb41bc8de@nixpkgs.nixlore.dev>
In-Reply-To: <295105@nixpkgs.nixlore.dev>
References: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105/commits/26dbb41bc8dedb7a05c3f01f7361f0104ca3e37d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not complete, as described in the comment.

You can now do:

    nix-repl> :b derivation (stdenv.makeDerivationArgument { name = "hi"; dontUnpack = true; buildPhase = "echo hi > $out"; dontInstall = true; })

or even:

    nix-repl> :b x // { type = "derivation"; }
    error: derivation name missing

    nix-repl> x.drvPath
    "/nix/store/zfnznggsbm48y2g130wg1h891gwbf6s4-hi.drv"

    nix-repl> :b x // { name = "okay"; type = "derivation"; }

    This derivation produced the following outputs:
      out -> /nix/store/szky5bcmil93q0jjqprzc52mia5nfgsc-hi

The latter is obviously NOT recommended, because it does not
produce a standard package attribute set. Point is, new code
could implement that logic without duplicating what's in
Nix's built-in derivation.nix file.
Among many other improvements.
 - For instance, no cmake/meson overhead where it's not needed.
 - Single fixpoint https://github.com/NixOS/nixpkgs/issues/273815
---
 pkgs/stdenv/generic/default.nix         | 3 +++
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 2cda43d5632f..6bb9d5f96479 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -158,6 +158,9 @@ let
 
       mkDerivation = mkDerivationFromStdenv stdenv;
 
+      # FIXME: figure out why mkDerivationFromStdenv is overridable and adapt this
+      makeDerivationArgument = (import ./make-derivation.nix { inherit lib config; } stdenv).makeDerivationArgument;
+
       inherit fetchurlBoot;
 
       inherit overrides;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index bf77213a3dfb..0a9f70e00770 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -588,5 +588,5 @@ extendDerivation
 
 in
 {
-  inherit mkDerivation;
+  inherit mkDerivation makeDerivationArgument;
 }
