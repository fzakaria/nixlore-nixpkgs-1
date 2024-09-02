From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Mon, 02 Sep 2024 16:26:44 +0000
Message-ID: <336494.rc1741114867@nixpkgs.nixlore.dev>
In-Reply-To: <336494.rc1741048839@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.rc1741048839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1741114867
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -3,51 +3,53 @@
> [...]
> -    sourceRoot = "${src.name}/theseus_gui";
> -    hash = "sha256-g/uUGfC9TQh0LE8ed51oFY17FySoeTvfaeEpzpNeMao=";
> +    hash = "sha256-xD04CD3fevIKZoXpjMo3tRF2r7K2IiMh1cNS7/FNx2I=";
>    };
> -  pnpmRoot = "theseus_gui";
>  
>    nativeBuildInputs = [
> +    cacert

It was as previously pnpm required it to fetch dependencies, but fetchPnpmDeps takes care of that now
The reintroduction is because of 0.8.2 now using turbo, which also requires cacert at runtime (this is commented now)
