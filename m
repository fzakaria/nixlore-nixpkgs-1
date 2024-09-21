From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tools: continue cleanup
Date: Sat, 21 Sep 2024 12:48:12 +0000
Message-ID: <343466.rc1769551096@nixpkgs.nixlore.dev>
In-Reply-To: <343466.rc1769550861@nixpkgs.nixlore.dev>
References: <343466@nixpkgs.nixlore.dev> <343466.rc1769550861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343466#discussion_r1769551096
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -104,145 +213,48 @@ in
> [...]
> -        nixos-generate-config
> -        nixos-option
> -        nixos-version
> -        nixos-enter
> -      ];
> +  imports = let
> +    mkToolModule = { name, package ? pkgs.${name} }: { config, ... }: {
> +      options.system.tools.${name}.enable = lib.mkEnableOption "${name} script" // {

I mostly want my server boxes to not have anything but nixos-version, but it's easier to make all of them optional than to bikeshed over which exact ones should be.
