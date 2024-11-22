From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Fri, 22 Nov 2024 13:34:39 +0000
Message-ID: <357647.rc1853925170@nixpkgs.nixlore.dev>
In-Reply-To: <357647.patch.973132522556@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev> <357647.patch.973132522556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647#discussion_r1853925170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -506,17 +506,17 @@ in
>      networking.fqdnOrHostName = mkOption {
>        readOnly = true;
>        type = types.str;
> -      default = if cfg.domain == null then cfg.hostName else cfg.fqdn;
> -      defaultText = literalExpression ''
> -        if cfg.domain == null then cfg.hostName else cfg.fqdn
> -      '';
> +      default =  if (cfg.hostName == "" || cfg.domain == null)

```suggestion
      default =  if (cfg.hostName != "" && cfg.domain == null)
```
shouldn't this be like this? otherwise we take an empty hostname as before.
