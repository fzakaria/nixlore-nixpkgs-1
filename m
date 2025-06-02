From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 02 Jun 2025 11:46:38 +0000
Message-ID: <402198.rc2120904389@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2094087732@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2094087732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2120904389
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -226,14 +229,14 @@ let
>            make $makeFlags \
>                -C . O="$buildRoot" $kernelBaseConfig \
>                ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
> -              $makeFlags
> +              ''${makeFlags[@]}

```
[nix-shell:~/src/nixpkgs]$ declare -p makeFlags 
declare -x makeFlags="O=\$(buildRoot) ARCH=x86_64 CROSS_COMPILE="
```

Doesn't look like an array to me.
