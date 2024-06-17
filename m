From: "Jules Lefebvre" <jules@julesdecube.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/redis: Add dbFilename setting to decice the dump file name
Date: Mon, 17 Jun 2024 20:23:56 +0000
Message-ID: <320607.patch.a21033a90a31@nixpkgs.nixlore.dev>
In-Reply-To: <320607@nixpkgs.nixlore.dev>
References: <320607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320607/commits/a21033a90a314736e812ad62258d90446e8f2aef
X-GitHub-Login: JulesdeCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduction of the dbFilename servee attribute to allow modification of
the hardcoded value.
---
 nixos/modules/services/databases/redis.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index d7d8433a4ae7..69f40dedff18 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -185,6 +185,12 @@ in
               '';
             };
 
+            dbFilename = mkOption {
+              type = types.str;
+              default = "dump.rdb";
+              description = "filename where to dump the DB";
+            };
+
             save = mkOption {
               type = with types; listOf (listOf int);
               default = [ [ 900 1 ] [ 300 10 ] [ 60 10000 ] ];
@@ -298,7 +304,7 @@ in
                   map
                     (d: "${toString (builtins.elemAt d 0)} ${toString (builtins.elemAt d 1)}")
                     config.save;
-              dbfilename = "dump.rdb";
+              dbfilename = config.dbFilename;
               appendfsync = config.appendFsync;
               slowlog-log-slower-than = config.slowLogLogSlowerThan;
               slowlog-max-len = config.slowLogMaxLen;
