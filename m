From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: allow passing parameters to auth endpoint
Date: Fri, 26 Apr 2024 11:09:01 +0000
Message-ID: <306938.rc1580874931@nixpkgs.nixlore.dev>
In-Reply-To: <306938.patch.ea525d3d11c8@nixpkgs.nixlore.dev>
References: <306938@nixpkgs.nixlore.dev> <306938.patch.ea525d3d11c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306938#discussion_r1580874931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -25,10 +25,41 @@ in
> [...]
>      virtualHosts = mkOption {
> -      type = types.listOf types.str;
> -      default = [];
> +      type = let
> +        vhostSubmodule = types.submodule {
> +          options = {
> +            allowed_groups = mkOption {
> +              type = types.nullOr (types.listOf types.str);

Should we assert that people do not set strings like &? or so here?
