From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/karakeep: expose meilisearch dumpless upgrades
Date: Thu, 19 Jun 2025 13:39:36 +0000
Message-ID: <418146.rc2157051081@nixpkgs.nixlore.dev>
In-Reply-To: <418146.patch.828e7a12a032@nixpkgs.nixlore.dev>
References: <418146@nixpkgs.nixlore.dev> <418146.patch.828e7a12a032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418146#discussion_r2157051081
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -4,220 +4,289 @@
> [...]
> -        ProtectHostname = true;
> -        ProtectKernelLogs = true;
> -        ProtectKernelModules = true;
> -        ProtectKernelTunables = true;
> -        ProtectSystem = "strict";
> -        RestrictNamespaces = true;
> -        RestrictRealtime = true;
> +      services.meilisearch.enable = cfg.meilisearch.enable;

i think you need to add ` services.meilisearch.dumplessUpgrade = cfg.meilisearch.dumplessUpgrade;` here. And probably a check to only let user set its value when `cfg.meilisearch.enable = true;`

edit: so `services.meilisearch.dumplessUpgrade = lib.mkIf (cfg.meilisearch.enable == true) cfg.meilisearch.dumplessUpgrade; `

OR

```
(lib.mkIf cfg.meilisearch.enable) {
    services.meilisearch.enable = true;
    services.meilisearch.dumplessUpgrade = cfg.meilisearch.dumplessUpgrade;
  };
```
