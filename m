From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Thu, 21 Nov 2024 14:33:16 +0000
Message-ID: <345913.rc1852248831@nixpkgs.nixlore.dev>
In-Reply-To: <345913.rc1825955865@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.rc1825955865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1852248831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -367,4 +386,69 @@ with lib;
> [...]
> +        use config.services.nginx.virtualHosts."${name}".onlySSL instead.
> +      '';
> +
> +    assertions = [
> +      (let
> +        matchedLocations = filterAttrs (n: v: v.root != null && v.alias != null) config.locations;
> +      in{
> +        assertion = (builtins.length (lib.attrValues matchedLocations)) > 0;

I changed it for now but I need to re-test it with my config but in the test it seems to work as expected. I have a variety of things but that didn't trigger it for my config.
