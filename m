From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Fri, 22 Nov 2024 13:39:56 +0000
Message-ID: <357647.rc1853932853@nixpkgs.nixlore.dev>
In-Reply-To: <357647.rc1853925170@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev> <357647.rc1853925170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647#discussion_r1853932853
X-GitHub-Login: oneingan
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

Not exactly, the regression occurs when `hostName` is empty and `domain` is defined. In that case, I want `fqdnOrHostname` to return `""`, not an error (as `networking.fqdn` does).
