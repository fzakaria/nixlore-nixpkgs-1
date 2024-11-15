From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silverbullet: 0.9.4 -> 0.10.4
Date: Fri, 15 Nov 2024 13:24:30 +0000
Message-ID: <356163.c2478808619@nixpkgs.nixlore.dev>
In-Reply-To: <356163@nixpkgs.nixlore.dev>
References: <356163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356163#issuecomment-2478808619
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the update to support deno 2, the app needs to manage a cache dir for remote deno packages ...
Sadly, the tests won't pass since network isn't available there.
Atm I'm not sure how to solve this.

This fixes the service for the default `silverbullet` user:

```diff
index a6a830e674b4..0d5ab8df1e83 100644
--- a/nixos/modules/services/web-apps/silverbullet.nix
+++ b/nixos/modules/services/web-apps/silverbullet.nix
@@ -100,6 +100,8 @@ in
         User = "${cfg.user}";
         Group = "${cfg.group}";
         EnvironmentFile = lib.mkIf (cfg.envFile != null) "${cfg.envFile}";
+        Environment = lib.mkIf (lib.hasPrefix "/var/lib/" cfg.spaceDir) "DENO_DIR=/var/cache/silverbullet/deno";
+        CacheDirectory = "silverbullet";
         StateDirectory = lib.mkIf (lib.hasPrefix "/var/lib/" cfg.spaceDir) (lib.last (lib.splitString "/" cfg.spaceDir));
         ExecStart = "${lib.getExe cfg.package} --port ${toString cfg.listenPort} --hostname '${cfg.listenAddress}' '${cfg.spaceDir}' " + lib.concatStringsSep " " cfg.extraArgs;
         Restart = "on-failure";
```

Cache dir after startup:

```
[root@arcadia:~]# ls -lrt /var/cache/silverbullet/deno/
total 32072
drwxr-xr-x 2 silverbullet silverbullet     4096 nov 15 14:13 npm
-rw-r--r-- 1 silverbullet silverbullet     4096 nov 15 14:13 node_analysis_cache_v2
-rw-r--r-- 1 silverbullet silverbullet     4096 nov 15 14:13 dep_analysis_cache_v2
-rw-r--r-- 1 silverbullet silverbullet    32768 nov 15 14:13 dep_analysis_cache_v2-shm
-rw-r--r-- 1 silverbullet silverbullet    32768 nov 15 14:13 v8_code_cache_v2-shm
-rw-r--r-- 1 silverbullet silverbullet    41232 nov 15 14:13 node_analysis_cache_v2-wal
-rw-r--r-- 1 silverbullet silverbullet    32768 nov 15 14:13 node_analysis_cache_v2-shm
drwxr-xr-x 3 silverbullet silverbullet     4096 nov 15 14:13 remote
drwxr-xr-x 3 silverbullet silverbullet     4096 nov 15 14:14 gen
-rw-r--r-- 1 silverbullet silverbullet 15278080 nov 15 14:14 v8_code_cache_v2
-rw-r--r-- 1 silverbullet silverbullet  1998232 nov 15 14:14 dep_analysis_cache_v2-wal
-rw-r--r-- 1 silverbullet silverbullet 15400592 nov 15 14:14 v8_code_cache_v2-wal
```

If someone wants to upgrade to this version overriding the package, it will need the cache-dir:

```
    systemd.services.silverbullet.serviceConfig = {
      Environment = "DENO_DIR=/var/cache/silverbullet/deno";
      CacheDirectory = "silverbullet";
    };
```

But we'll need to find another way to package this.
Probably a deno builder like https://github.com/NixOS/nixpkgs/pull/326003
