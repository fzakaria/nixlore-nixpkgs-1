From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:29:32 +0000
Message-ID: <320328.rc1658350323@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658350323
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
> @@ -0,0 +1,56 @@
> [...]
> +  meta,
> +  pname,
> +}: let
> +  arch =
> +    if stdenv.isAarch64
> +    then "arm64"
> +    else "x86_64";
> +in

The local variable `arch` can be replaced with `stdenv.hostPlatform.darwinArch` or `stdenv.targetPlatform.darwinArch`:
```suggestion
}:
```

I'd recommend removing the indentation or even better format the files using [nixfmt](https://github.com/NixOS/nixfmt): `nix run github:NixOS/nixfmt pkgs/applications/misc/snowsql/darwin.nix`
