From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Sat, 23 Nov 2024 16:34:39 +0000
Message-ID: <345913.rc1855222846@nixpkgs.nixlore.dev>
In-Reply-To: <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1855222846
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -364,4 +383,71 @@ with lib;
> [...]
> +
> +    assertions = [
> +      (let
> +        matchedLocations = filterAttrs (n: v: v.root != null && v.alias != null) config.locations;
> +      in {
> +        assertion = matchedLocations == { };
> +        message = ''
> +          Only one of root or alias can be specified on services.nginx.virtualHosts."${name}".locations: ${lib.concatStringsSep ", " (attrValues matchedLocations)}.

This gives me `error: cannot coerce a set to a string`. I think you meant `attrNames` here?
