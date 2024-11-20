From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Wed, 20 Nov 2024 22:35:14 +0000
Message-ID: <357647.rc1851068862@nixpkgs.nixlore.dev>
In-Reply-To: <357647.patch.973132522556@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev> <357647.patch.973132522556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647#discussion_r1851068862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -506,17 +506,19 @@ in
> [...]
> -      default = if cfg.domain == null then cfg.hostName else cfg.fqdn;
> +      default =  if (cfg.hostName == "" || cfg.domain == null)
> +        then cfg.hostName
> +        else cfg.fqdn;
>        defaultText = literalExpression ''
> -        if cfg.domain == null then cfg.hostName else cfg.fqdn
> +        if (cfg.hostName == "" || cfg.domain == null) then cfg.hostName else cfg.fqdn;
>        '';

```suggestion
      defaultText = literalExpression "if (cfg.hostName == "" || cfg.domain == null) then cfg.hostName else cfg.fqdn";
```
