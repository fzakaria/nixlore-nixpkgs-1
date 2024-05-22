From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 12:26:25 +0000
Message-ID: <312268.rc1609858348@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1609462661@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1609462661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609858348
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -69,6 +75,19 @@ in {
>        '';
>      };
>  
> +    extraPackages = lib.mkOption {

Those functions should be called twice, once for 64-bit packages (with the 64-bit package set), and once for 32-bit packages. Or am I wrong here?
