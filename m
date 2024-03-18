From: "lawcho" <lawcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neo4j launch failure: log4j config validation
Date: Mon, 18 Mar 2024 13:06:28 +0000
Message-ID: <296157.c2003859842@nixpkgs.nixlore.dev>
In-Reply-To: <296157@nixpkgs.nixlore.dev>
References: <296157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296157#issuecomment-2003859842
X-GitHub-Login: lawcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs OK with `NEO4J_HOME=$(mktemp -d) nix run nixpkgs#neo4j --impure console`

Patching nixpkgs works too:

```diff
diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index 7de1967583..a7925f0505 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -1,4 +1,15 @@
-{ stdenv, lib, fetchurl, nixosTests, makeWrapper, openjdk11, which, gawk }:
+{ stdenv
+, lib
+, fetchurl
+, nixosTests
+, makeWrapper
+, openjdk11
+, which
+, gawk
+# Where neo4j should write its run-time,
+# installaton-wide, mutable data (e.g. logs)
+, runTimeNeo4jDir ? "/tmp/neo4j"
+}:
 
 stdenv.mkDerivation rec {
   pname = "neo4j";
@@ -12,6 +23,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+
+    # By default neo4j tries to write its logs etc. into its installation dir,
+    # which fails because /nix/store is read-only
+    echo "dbms.directories.data=${runTimeNeo4jDir}/data" >> conf/neo4j.conf
+    echo "dbms.directories.logs=${runTimeNeo4jDir}/logs" >> conf/neo4j.conf
+    echo "dbms.directories.run=${runTimeNeo4jDir}/run" >> conf/neo4j.conf
+
     mkdir -p "$out/share/neo4j"
     cp -R * "$out/share/neo4j"
```
