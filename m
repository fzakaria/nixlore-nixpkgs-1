From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Fri, 01 Nov 2024 15:24:43 +0000
Message-ID: <345913.rc1825953090@nixpkgs.nixlore.dev>
In-Reply-To: <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1825953090
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -367,4 +386,69 @@ with lib;
> [...]
> +      '';
> +
> +    assertions = [
> +      (let
> +        matchedLocations = filterAttrs (n: v: v.root != null && v.alias != null) config.locations;
> +      in{
> +        assertion = (builtins.length (lib.attrValues matchedLocations)) > 0;
> +        message = "Only one of root or alias can be specified on location ${lib.concatStringsSep ", " (attrValues matchedLocations)}.";

I think we should also mention which vhost this affects now that we have the information.
