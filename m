From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: remove with lib usage
Date: Tue, 15 Jul 2025 20:25:24 +0000
Message-ID: <413393.c3075438975@nixpkgs.nixlore.dev>
In-Reply-To: <413393@nixpkgs.nixlore.dev>
References: <413393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413393#issuecomment-3075438975
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> use lib functions explizite and format file

commit message should be: "nixos/nextcloud: remove with lib usage"

Does "and format file" refer to using nixfmt or does it refer to this change here, we can probably just drop the "an format file" phrase since this isn't a substantial change 

```diff
       services.nextcloud = {
         caching.redis = lib.mkIf cfg.configureRedis true;
         settings = mkMerge [
-          ({
+          {
             datadirectory = lib.mkDefault "${datadir}/data";
             trusted_domains = [ cfg.hostName ];
             "upgrade.disable-web" = true;
             # NixOS already provides its own integrity check and the nix store is read-only, therefore Nextcloud does not need to do its own integrity checks.
             "integrity.check.disabled" = true;
-          })
+          }
           (lib.mkIf cfg.configureRedis {
             "memcache.distributed" = ''\OC\Memcache\Redis'';
             "memcache.locking" = ''\OC\Memcache\Redis'';
```
