From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 11:37:39 +0000
Message-ID: <312268.rc1609794547@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1609462661@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1609462661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609794547
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -69,6 +75,19 @@ in {
>        '';
>      };
>  
> +    extraPackages = lib.mkOption {

No. For package's argument  `extraPkgs` , we may not have the same `pkgs` as which called the pcakcge itself while overriding. So providing a function to pass `pkgs` is necessary.

For NixOS option 'extraPackages', users should always get the same `pkgs` in their NixOS configuration globally, as the flake input or `<nixpkgs>` .

I have checked the already existing `extraPackages` in NixOS Search - options, most of their types is list of packages, the remain, whose type are function that evaluates to a(n) list of package, all has argument `pythonPackages` or `haskellPakcages`.
