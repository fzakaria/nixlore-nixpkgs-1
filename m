From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 18 Sep 2024 19:46:25 +0000
Message-ID: <324911.rc1765615664@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1765615664
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -7,148 +7,276 @@
> [...]
>  
> -with lib;
> -
>  let
>    cfg = config.virtualisation.xen;
> +
> +  xenBootBuilderPath = "${
> +    pkgs.writeShellApplication {

I would like to see this package factored out into its own variable, so that you don’t have to keep the huge `${…}` in your mental context stack to make sense of the path at the end. (Maybe you could use `lib.getExe`, even?)
