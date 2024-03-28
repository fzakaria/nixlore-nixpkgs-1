From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresql: add lightweight extensionCheck helper
Date: Thu, 28 Mar 2024 13:15:49 +0000
Message-ID: <299756.patch.b69d0b2decc5@nixpkgs.nixlore.dev>
In-Reply-To: <299756@nixpkgs.nixlore.dev>
References: <299756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299756/commits/b69d0b2decc5ec0c6843d2a64fe8d490262b2230
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could use this helper to validate whether a extension is usable.
---
 pkgs/servers/sql/postgresql/generic.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 7f9e561f877b..8382122667f1 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -5,6 +5,7 @@ let
       { stdenv, lib, fetchurl, makeWrapper, fetchpatch
       , glibc, zlib, readline, openssl, icu, lz4, zstd, systemd, libossp_uuid
       , pkg-config, libxml2, tzdata, libkrb5, substituteAll, darwin
+      , stdenvNoCC, postgresqlTestHook
       , linux-pam
 
       # This is important to obtain a version of `libpq` that does not depend on systemd.
@@ -242,6 +243,21 @@ let
               inherit rustc cargo;
             };
           };
+          extensionCheck = { sql, postgresqlPackage, ... }@extraArgs: stdenvNoCC.mkDerivation ({
+            inherit sql;
+            name = "postgresql-extension-check";
+            dontUnpack = true;
+            doCheck = true;
+            nativeCheckInputs = [ postgresqlTestHook postgresqlPackage ];
+            failureHook = "postgresqlStop";
+            passAsFile = [ "sql" ];
+            checkPhase = ''
+              runHook preCheck
+              psql -a -v ON_ERROR_STOP=1 -f $sqlPath
+              runHook postCheck
+            '';
+            installPhase = "touch $out";
+          } // extraArgs);
         };
         newSelf = self // scope;
         newSuper = { callPackage = newScope (scope // this.pkgs); };
