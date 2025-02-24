From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rke2: switch to minor release versions
Date: Mon, 24 Feb 2025 18:24:59 +0000
Message-ID: <379844.rc1968198290@nixpkgs.nixlore.dev>
In-Reply-To: <379844.rc1944950504@nixpkgs.nixlore.dev>
References: <379844@nixpkgs.nixlore.dev> <379844.rc1944950504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379844#discussion_r1968198290
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
> @@ -42,107 +41,108 @@ lib:
>    # Testing dependencies
>    nixosTests,
>    testers,
> -  rke2,
>  }:
> +let
> +  rke2 = buildGoModule rec {

Great idea but I think this isn't supported, at least I can't get it to work
