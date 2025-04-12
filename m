From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages: use lib.extendMkDerivation in postgresqlBuildExtension
Date: Sat, 12 Apr 2025 19:04:01 +0000
Message-ID: <398194.patch.54d293fc5056@nixpkgs.nixlore.dev>
In-Reply-To: <398194@nixpkgs.nixlore.dev>
References: <398194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398194/commits/54d293fc50564787db8252c2468d97aa44655ead
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/postgresqlBuildExtension.nix     | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix b/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
index 9ea82fb80f84..e328a0783993 100644
--- a/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
+++ b/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
@@ -63,10 +63,14 @@
   nix-update-script,
 }:
 
-args:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
 
-let
-  postgresqlBuildExtension =
+  excludeDrvArgNames = [
+    "enableUpdateScript"
+  ];
+
+  extendDrvArgs =
     finalAttrs:
     {
       enableUpdateScript ? true,
@@ -145,5 +149,4 @@ let
         ''
         + prevAttrs.postInstall or "";
     };
-in
-stdenv.mkDerivation (lib.extends postgresqlBuildExtension (lib.toFunction args))
+}
