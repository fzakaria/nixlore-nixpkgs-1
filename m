From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Mon, 25 Nov 2024 12:46:11 +0000
Message-ID: <357647.rc1856557586@nixpkgs.nixlore.dev>
In-Reply-To: <357647.rc1853925170@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev> <357647.rc1853925170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647#discussion_r1856557586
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

I find the condition a bit hard to understand when we re-use the empty string hostname in that case.

Also I think this not really covers the original usecase anymore. Before you would always get either a hostname or a fqdn where as empty string probably breaks most usages of it.
