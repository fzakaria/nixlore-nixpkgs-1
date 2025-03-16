From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/72] postgresql: split postgresqlTestExtension into separate file
Date: Sun, 16 Mar 2025 20:39:06 +0000
Message-ID: <390487.patch.259b4ff913bf@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/259b4ff913bf374dfd7029636db6b8d8c5611900
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix       | 28 +---------------
 .../postgresql/postgresqlTestExtension.nix    | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/servers/sql/postgresql/postgresqlTestExtension.nix

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 0a2dee57c66a..9c487a14ea93 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -425,33 +425,7 @@ let
                 inherit (llvmPackages) llvm;
                 postgresql = this;
                 stdenv = stdenv';
-                postgresqlTestExtension =
-                  {
-                    finalPackage,
-                    withPackages ? [ ],
-                    ...
-                  }@extraArgs:
-                  stdenvNoCC.mkDerivation (
-                    {
-                      name = "${finalPackage.name}-test-extension";
-                      dontUnpack = true;
-                      doCheck = true;
-                      nativeCheckInputs = [
-                        postgresqlTestHook
-                        (this.withPackages (ps: [ finalPackage ] ++ (map (p: ps."${p}") withPackages)))
-                      ];
-                      failureHook = "postgresqlStop";
-                      postgresqlTestUserOptions = "LOGIN SUPERUSER";
-                      passAsFile = [ "sql" ];
-                      checkPhase = ''
-                        runHook preCheck
-                        psql -a -v ON_ERROR_STOP=1 -f "$sqlPath"
-                        runHook postCheck
-                      '';
-                      installPhase = "touch $out";
-                    }
-                    // extraArgs
-                  );
+                postgresqlTestExtension = newSuper.callPackage ./postgresqlTestExtension.nix { };
                 postgresqlBuildExtension = newSuper.callPackage ./postgresqlBuildExtension.nix { };
               };
               newSelf = self // scope;
diff --git a/pkgs/servers/sql/postgresql/postgresqlTestExtension.nix b/pkgs/servers/sql/postgresql/postgresqlTestExtension.nix
new file mode 100644
index 000000000000..468a89a3b2e2
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/postgresqlTestExtension.nix
@@ -0,0 +1,32 @@
+{
+  postgresql,
+  postgresqlTestHook,
+  stdenvNoCC,
+}:
+
+{
+  finalPackage,
+  withPackages ? [ ],
+  ...
+}@extraArgs:
+stdenvNoCC.mkDerivation (
+  {
+    name = "${finalPackage.name}-test-extension";
+    dontUnpack = true;
+    doCheck = true;
+    nativeCheckInputs = [
+      postgresqlTestHook
+      (postgresql.withPackages (ps: [ finalPackage ] ++ (map (p: ps."${p}") withPackages)))
+    ];
+    failureHook = "postgresqlStop";
+    postgresqlTestUserOptions = "LOGIN SUPERUSER";
+    passAsFile = [ "sql" ];
+    checkPhase = ''
+      runHook preCheck
+      psql -a -v ON_ERROR_STOP=1 -f "$sqlPath"
+      runHook postCheck
+    '';
+    installPhase = "touch $out";
+  }
+  // extraArgs
+)
