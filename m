From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Thu, 13 Feb 2025 12:25:10 +0000
Message-ID: <380046.rc1954404543@nixpkgs.nixlore.dev>
In-Reply-To: <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1954404543
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,188 @@
> [...]
> +          ++ cfg.extraArgs
> +          ++ [
> +            "server"
> +          ]
> +          ++ cfg.extraServerArgs
> +        );
> +        Restart = "on-failure";
> +        DynamicUser = true;

```suggestion
        CapabilityBoundingSet = [ "" ];
        DynamicUser = true;
```

Denying all capabilities is an easy win.
