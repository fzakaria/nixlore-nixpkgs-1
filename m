From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: disable failing test on musl
Date: Sun, 04 Feb 2024 11:06:16 +0000
Message-ID: <286245.rc1477280085@nixpkgs.nixlore.dev>
In-Reply-To: <286245.patch.b8ecc76da214@nixpkgs.nixlore.dev>
References: <286245@nixpkgs.nixlore.dev> <286245.patch.b8ecc76da214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286245#discussion_r1477280085
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -26,6 +25,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-SZ1/o0WplsG7ZQ9cZ0nh2SkRH6bs4L4OmGh/7mEkU24=";
>    };
>  
> +  patches =
> +    # Disable one failing test with musl libc, also seen by alpine
> +    # https://github.com/bluez/bluez/issues/726
> +    lib.optional (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64 && finalAttrs.doCheck)

```suggestion
    lib.optional (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64)
```

Doesn't really make sense to have two different sets of patches for x86_64 musl depending on whether tests are enabled, right?
