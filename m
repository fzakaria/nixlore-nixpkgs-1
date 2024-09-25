From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: 0.27.1 -> 0.28.0
Date: Wed, 25 Sep 2024 13:09:19 +0000
Message-ID: <336074.rc1775201393@nixpkgs.nixlore.dev>
In-Reply-To: <336074.patch.18ce9a750306@nixpkgs.nixlore.dev>
References: <336074@nixpkgs.nixlore.dev> <336074.patch.18ce9a750306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336074#discussion_r1775201393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -9,15 +10,19 @@
>    resticprofile,
>  }:
>  
> -buildGoModule rec {
> +let
> +  # can be removed when the default go version is at least 1.23
> +  buildGoModule' = buildGoModule.override { go = go_1_23; };

Why wasn't buildGo123Module used instead?
