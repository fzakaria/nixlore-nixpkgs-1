From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Thu, 21 Nov 2024 14:08:14 +0000
Message-ID: <345913.rc1852199727@nixpkgs.nixlore.dev>
In-Reply-To: <345913.rc1825956612@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.rc1825956612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1852199727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -4,10 +4,28 @@
> [...]
> +in
> +{ config, name, ... }:
>  
>  with lib;
>  {
>    options = {
> +    assertions = mkOption {
> +      type = types.listOf (types.attrsOf types.anything);

Not that I can remember
