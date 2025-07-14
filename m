From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: add option to configure nsncd worker count
Date: Mon, 14 Jul 2025 00:11:14 +0000
Message-ID: <422695.rc2203640272@nixpkgs.nixlore.dev>
In-Reply-To: <422695.patch.623da67a2962@nixpkgs.nixlore.dev>
References: <422695@nixpkgs.nixlore.dev> <422695.patch.623da67a2962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422695#discussion_r2203640272
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -79,6 +79,15 @@ in
>          '';
>        };
>  
> +      workerThreads = lib.mkOption {
> +        type = lib.types.number;

This can be `lib.types.int` or even `lib.types.ints.positive` instead.
