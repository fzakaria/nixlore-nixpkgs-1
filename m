From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Fri, 02 Aug 2024 18:19:38 +0000
Message-ID: <331465.rc1702178533@nixpkgs.nixlore.dev>
In-Reply-To: <331465.patch.6a8e12421c0e@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev> <331465.patch.6a8e12421c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1702178533
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -328,6 +328,7 @@ in
>        };
>        preStart = ''
>          mkdir -m 0755 -p ${smokepingHome}/cache ${smokepingHome}/data
> +        chown -R ${cfg.user}:${cfg.user} ${smokepingHome}/{cache,data}

```suggestion
        chown -R ${cfg.user}:${cfg.group} ${smokepingHome}/{cache,data}
```
