From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pgjwt: add extension test
Date: Thu, 28 Mar 2024 13:15:50 +0000
Message-ID: <299756.patch.bfcb3bf6f942@nixpkgs.nixlore.dev>
In-Reply-To: <299756@nixpkgs.nixlore.dev>
References: <299756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299756/commits/bfcb3bf6f94221cb6c3d820b6754c868127580ed
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgjwt.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
index 2b6ee2edaf85..b637cefb9a3e 100644
--- a/pkgs/servers/sql/postgresql/ext/pgjwt.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, unstableGitUpdater }:
+{ lib, stdenv, fetchFromGitHub, postgresql, unstableGitUpdater, extensionCheck }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pgjwt";
   version = "unstable-2023-03-02";
 
@@ -19,6 +19,15 @@ stdenv.mkDerivation {
 
   passthru.updateScript = unstableGitUpdater { };
 
+  passthru.tests.extension = extensionCheck {
+    postgresqlPackage = postgresql.withPackages (_: [ finalAttrs.finalPackage ]);
+    sql = ''
+      CREATE EXTENSION pgjwt CASCADE;
+
+      SELECT sign('{"sub":"1234567890","name":"John Doe","admin":true}', 'secret');
+    '';
+  };
+
   meta = with lib; {
     description = "PostgreSQL implementation of JSON Web Tokens";
     longDescription = ''
@@ -28,4 +37,4 @@ stdenv.mkDerivation {
     platforms = postgresql.meta.platforms;
     maintainers = with maintainers; [spinus];
   };
-}
+})
