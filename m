From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] disko: depend on nixos-install directly
Date: Mon, 16 Sep 2024 15:51:18 +0000
Message-ID: <342320.rc1761417589@nixpkgs.nixlore.dev>
In-Reply-To: <342320.r2307070445@nixpkgs.nixlore.dev>
References: <342320@nixpkgs.nixlore.dev> <342320.r2307070445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342320#discussion_r1761417589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -69,16 +69,7 @@ let
> [...]
> -    inherit (pkgs) runtimeShell;
> -    path = makeBinPath [
> -      pkgs.util-linuxMinimal
> -    ];
> -    manPage = ./manpages/nixos-enter.8;
> -  };
> -
> +  nixos-enter = pkgs.nixos-enter;

nit: could be moved up to the inherit from nixos-option.
