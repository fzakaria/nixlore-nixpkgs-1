From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ombi: allow overriding package in module
Date: Wed, 02 Oct 2024 02:05:41 +0000
Message-ID: <345814.rc1783757785@nixpkgs.nixlore.dev>
In-Reply-To: <345814.patch.5d0b78289d3f@nixpkgs.nixlore.dev>
References: <345814@nixpkgs.nixlore.dev> <345814.patch.5d0b78289d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345814#discussion_r1783757785
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
> @@ -58,7 +60,7 @@ in {
>          Type = "simple";
>          User = cfg.user;
>          Group = cfg.group;
> -        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
> +        ExecStart = "${cfg.package}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";

```suggestion
        ExecStart = "${lib.getExe cfg.package} --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
```
