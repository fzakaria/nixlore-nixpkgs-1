From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandra.tests: fix the eval
Date: Sat, 05 Jul 2025 05:46:10 +0000
Message-ID: <422612.patch.2815b62dd30a@nixpkgs.nixlore.dev>
In-Reply-To: <422612@nixpkgs.nixlore.dev>
References: <422612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422612/commits/2815b62dd30ad0188eb5bee757c80670c79a5e91
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval failed as:

    $ nix-instantiate -A cassandra.tests
    error:
       … while evaluating the attribute 'nixos'
         at pkgs/servers/nosql/cassandra/generic.nix:124:9:
          123|       {
          124|         nixos =
             |         ^
          125|           assert test.testPackage.version == version;

       … in the condition of the assert statement
         at pkgs/servers/nosql/cassandra/generic.nix:125:11:
          124|         nixos =
          125|           assert test.testPackage.version == version;
             |           ^
          126|           test;

       error: attribute 'cassandra_4' missing
       at pkgs/servers/nosql/cassandra/generic.nix:121:16:
          120|       let
          121|         test = nixosTests."cassandra_${generation}";
             |                ^
          122|       in
       Did you mean cassandra?
---
 pkgs/servers/nosql/cassandra/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index 4cd3944d3156..47c78ea35029 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
   passthru = {
     tests =
       let
-        test = nixosTests."cassandra_${generation}";
+        test = nixosTests.cassandra;
       in
       {
         nixos =
