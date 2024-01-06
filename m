From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools: disable dynamic linker for static pie
Date: Sat, 06 Jan 2024 11:32:08 +0000
Message-ID: <279046.rc1443723629@nixpkgs.nixlore.dev>
In-Reply-To: <279046.patch.d9176d0d8694@nixpkgs.nixlore.dev>
References: <279046@nixpkgs.nixlore.dev> <279046.patch.d9176d0d8694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279046#discussion_r1443723629
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/add-hardening.sh b/pkgs/build-support/bintools-wrapper/add-hardening.sh
> @@ -42,8 +42,13 @@ for flag in "${!hardeningEnableMap[@]}"; do
>              || " ${params[*]} " =~ " -r " \
>              || " ${params[*]} " =~ " -Ur " \
>              || " ${params[*]} " =~ " -i ") ]]; then
> -        if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling LDFlags -pie >&2; fi
> -        hardeningLDFlags+=('-pie')
> +        if (( @isStatic@ )); then
> +          if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling LDFlags -pie --no-dynamic-linker >&2; fi

Maybe

```bash
hardeningLDFlags+=('-pie')
if (( @isStatic@ )); then
    hardeningLDFlags+=('--no-dynamic-linker')
fi
```
