From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] postgresqlTestHook: mark as broken for darwin
Date: Sun, 23 Mar 2025 16:08:56 +0000
Message-ID: <392430.patch.dec961382c44@nixpkgs.nixlore.dev>
In-Reply-To: <392430@nixpkgs.nixlore.dev>
References: <392430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392430/commits/dec961382c44dce1aa70d15431ce468cf681fb76
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to:
https://github.com/NixOS/nix/issues/12548
https://git.lix.systems/lix-project/lix/issues/691
---
 pkgs/by-name/po/postgresqlTestHook/package.nix | 8 +++++++-
 pkgs/tools/admin/pgadmin/default.nix           | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postgresqlTestHook/package.nix b/pkgs/by-name/po/postgresqlTestHook/package.nix
index e9e77b0bbe6f..89da82df502e 100644
--- a/pkgs/by-name/po/postgresqlTestHook/package.nix
+++ b/pkgs/by-name/po/postgresqlTestHook/package.nix
@@ -1,8 +1,14 @@
-{ callPackage, makeSetupHook }:
+{
+  callPackage,
+  makeSetupHook,
+  stdenv,
+}:
 
 makeSetupHook {
   name = "postgresql-test-hook";
   passthru.tests = {
     simple = callPackage ./test.nix { };
   };
+  # See comment in postgresql's generic.nix doInstallCheck section.
+  meta.broken = stdenv.hostPlatform.isDarwin;
 } ./postgresql-test-hook.sh
diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
index ff81bde603f5..f011182a154e 100644
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -219,7 +219,7 @@ pythonPackages.buildPythonApplication rec {
   ];
 
   # sandboxing issues on aarch64-darwin, see https://github.com/NixOS/nixpkgs/issues/198495
-  doCheck = postgresql.doCheck;
+  doCheck = !postgresqlTestHook.meta.broken;
 
   checkPhase = ''
     runHook preCheck
