From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drop nix 2.18
Date: Thu, 28 Nov 2024 23:20:40 +0000
Message-ID: <359215.rc1862753086@nixpkgs.nixlore.dev>
In-Reply-To: <359215@nixpkgs.nixlore.dev>
References: <359215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359215#discussion_r1862753086
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
> @@ -14,7 +14,7 @@
>    nixOverride ? null,
>    nix-plugin-pijul,
>  }:
> -let nix = if nixOverride != null then nixOverride else nixVersions.nix_2_18;
> +let nix = if nixOverride != null then nixOverride else nixVersions.stable;

This was done because it might not (and this case I think will not?) compile with newer Nix versions. I just PRed an update that raises this to 2.24: #360005
