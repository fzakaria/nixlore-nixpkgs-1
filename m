From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Sun, 06 Oct 2024 00:21:39 +0000
Message-ID: <345913.rc1788771535@nixpkgs.nixlore.dev>
In-Reply-To: <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1788771535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -367,4 +386,74 @@ with lib;
> [...]
> +        config.services.nginx.virtualHosts."${name}".enableSSL is deprecated,
> +        use config.services.nginx.virtualHosts."${name}".onlySSL instead.
> +      '';
> +
> +    assertions = [
> +      {
> +        assertion = all (l: l.root == null || l.alias == null) (attrValues config.locations);
> +        message = "Only one of nginx root or alias can be specified on a location.";

This evaluates to ``Only one of nginx root or alias can be specified on a location.`` and we should add a location here, too.
