From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pljava:init at version 1.6.7
Date: Sun, 03 Nov 2024 23:11:43 +0000
Message-ID: <353530.patch.013fcf74f336@nixpkgs.nixlore.dev>
In-Reply-To: <353530@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530/commits/013fcf74f336963c5bd82613034b186a82c6177e
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/default.nix |  2 +
 pkgs/servers/sql/postgresql/ext/pljava.nix  | 55 +++++++++++++++++++++
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pljava.nix

diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
index 0a0a41aeb128..dead636f6941 100644
--- a/pkgs/servers/sql/postgresql/ext/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/default.nix
@@ -54,6 +54,8 @@ self: super: {
 
     pgvector = super.callPackage ./pgvector.nix { };
 
+    pljava = super.callPackage ./pljava.nix { };
+
     plpgsql_check = super.callPackage ./plpgsql_check.nix { };
 
     plr = super.callPackage ./plr.nix { };
diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
new file mode 100644
index 000000000000..7c4a3596fbc8
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pljava.nix
@@ -0,0 +1,55 @@
+{ stdenv, lib, fetchFromGitHub, openssl, openjdk, maven, postgresql, libkrb5, makeWrapper, gcc, pkg-config, which }:
+
+maven.buildMavenPackage rec {
+  pname = "pljava";
+
+  version = "1.6.7";
+
+  src = fetchFromGitHub {
+    owner = "tada";
+    repo = "pljava";
+    rev = "V1_6_7";
+    sha256 = "sha256-M17adSLsw47KZ2BoUwxyWkXKRD8TcexDAy61Yfw4fNU=";
+
+  };
+
+  mvnParameters = "clean install -Dmaven.test.skip -DskipTests -Dmaven.javadoc.skip=true";
+
+  mvnHash = "sha256-lcxRduh/nKcPL6YQIVTsNH0L4ga0LgJpQKgX5IPkRzs=";
+
+  nativeBuildInputs = [ makeWrapper maven openjdk postgresql openssl postgresql gcc libkrb5 pkg-config ];
+
+  buildInputs = [ stdenv.cc.cc.lib which];
+
+  buildPhase = ''
+    export PATH=$(lib.makeBinPath [ postgresql ]):$PATH
+  '';
+
+  buildOffline = true;
+
+  installPhase = ''
+    mkdir -p $out/pljavabuild
+    cp -r *   $out/pljavabuild
+    mkdir -p $out/share/postgresql/extension/pljava
+    mkdir -p $out/share/postgresql/pljava
+    mkdir -p $out/lib
+    mkdir -p $out/etc
+    java -Dpgconfig=${postgresql}/bin/pg_config \
+      -Dpgconfig.sharedir=$out/share \
+      -Dpgconfig.sysconfdir=$out/etc/pljava.policy \
+      -Dpgconfig.pkglibdir=$out/lib \
+      -jar $out/pljavabuild/pljava-packaging/target/pljava-pg15.jar
+    cp $out/share/pljava/* $out/share/postgresql/extension/pljava
+    cp $out/share/pljava/* $out/share/postgresql/pljava
+    cp $out/share/extension/*.control $out/share/postgresql/extension
+    rm -r $out/pljavabuild
+  '';
+
+  meta = with lib; {
+    description = "PL/Java extension for PostgreSQL";
+    homepage = https://github.com/tada/pljava;
+    license = licenses.bsd3;
+    platforms = postgresql.meta.platforms;
+    maintainers = [ maintainers.samrose ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f655cc081273..630eb62a1fb1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -961,6 +961,7 @@ mapAliases {
   pgjwt = postgresqlPackages.pgjwt;
   pgroonga = postgresqlPackages.pgroonga;
   pgtap = postgresqlPackages.pgtap;
+  pljava = postgresqlPackages.pljava;
   plv8 = postgresqlPackages.plv8;
   postgis = postgresqlPackages.postgis;
   tex-match = throw "'tex-match' has been removed due to lack of maintenance upstream. Consider using 'hieroglyphic' instead"; # Added 2024-09-24
