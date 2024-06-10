From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 01:00:53 +0000
Message-ID: <317772.rc1632474764@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1632464811@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1632464811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632474764
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -24,7 +24,10 @@ in
>        #
>        #   https://github.com/NixOS/nixpkgs/issues/272591
>        #
> -      [(import ../../pkgs/test/release {})]
> +      [(import ../../pkgs/test/release {
> +        inherit pkgs lib;
> +        pkgs-path = pkgs.path;
> +      })]

Alright, removed `pkgs-path`.
