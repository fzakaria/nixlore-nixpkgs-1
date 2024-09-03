From: "Assistant" <Assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Tue, 03 Sep 2024 01:43:15 +0000
Message-ID: <338579.rc1741336522@nixpkgs.nixlore.dev>
In-Reply-To: <338579.rc1741327909@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.rc1741327909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741336522
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -70,30 +238,30 @@ in
> [...]
>        group = mkOption {
>          type = types.str;
> -        default = "nogroup";
> +        default = "syncplay";
>          description = ''
>            Group to use when running Syncplay.
>          '';
>        };

Additionally, with option 2 were you thinking something like this?
```nix
      serviceConfig = rec {
        User = mkIf (cfg.user != null) cfg.user;
        Group = mkIf (cfg.group != null) cfg.group;
        DynamicUser = cfg.user == null && cfg.group == null;
        StateDirectory = mkIf DynamicUser "syncplay";
        WorkingDirectory = mkIf DynamicUser "%S/syncplay";
        [ ... ]
      };
```
