From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] postgresql: sort and group dependencies
Date: Fri, 22 Nov 2024 19:45:54 +0000
Message-ID: <358238.patch.a2128516a703@nixpkgs.nixlore.dev>
In-Reply-To: <358238@nixpkgs.nixlore.dev>
References: <358238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358238/commits/a2128516a703f832455e8b22f37e8b66379ff04c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of structure and much more diff-friendly.
---
 pkgs/servers/sql/postgresql/generic.nix | 76 ++++++++++++++++++-------
 1 file changed, 56 insertions(+), 20 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 5adb3db67db6..4941ac4c2991 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -1,34 +1,70 @@
 let
 
   generic =
-      # dependencies
-      { stdenv, lib, fetchurl, fetchpatch, makeWrapper
-      , glibc, zlib, readline, openssl, icu, lz4, zstd, systemdLibs, libuuid
-      , pkg-config, libxml2, tzdata, libkrb5, substituteAll, darwin
-      , linux-pam, bison, flex, perl, docbook_xml_dtd_45, docbook-xsl-nons, libxslt
-
-      , removeReferencesTo, writeShellScriptBin
-
-      , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs
-      , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic
-
-      # for postgresql.pkgs
-      , self, newScope, buildEnv
-      , stdenvNoCC, postgresqlTestHook
+      # utils
+      { stdenv
+      , fetchpatch
+      , fetchurl
+      , lib
+      , substituteAll
+      , writeShellScriptBin
 
       # source specification
-      , version, hash, muslPatches ? {}
-
-      # for tests
-      , testers, nixosTests
+      , hash
+      , muslPatches ? {}
+      , version
+
+      # runtime dependencies
+      , darwin
+      , glibc
+      , icu
+      , libuuid
+      , libxml2
+      , linux-pam
+      , lz4
+      , openssl
+      , readline
+      , tzdata
+      , zlib
+      , zstd
+
+      # build dependencies
+      , bison
+      , docbook-xsl-nons
+      , docbook_xml_dtd_45
+      , flex
+      , libxslt
+      , makeWrapper
+      , perl
+      , pkg-config
+      , removeReferencesTo
+
+      # passthru
+      , buildEnv
+      , newScope
+      , nixosTests
+      , postgresqlTestHook
+      , self
+      , stdenvNoCC
+      , testers
+
+      # GSSAPI
+      , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic
+      , libkrb5
 
       # JIT
-      , jitSupport
-      , nukeReferences, llvmPackages, overrideCC
+      , jitSupport # not default on purpose, this is set via "_jit or not" attributes
+      , llvmPackages
+      , nukeReferences
+      , overrideCC
 
       # PL/Python
       , pythonSupport ? false
       , python3
+
+      # Systemd
+      , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs
+      , systemdLibs
     } @args:
   let
     atLeast = lib.versionAtLeast version;
