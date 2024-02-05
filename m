From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Mon, 05 Feb 2024 19:00:13 +0000
Message-ID: <286518.rc1478754855@nixpkgs.nixlore.dev>
In-Reply-To: <286518.patch.128fde0acec2@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev> <286518.patch.128fde0acec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#discussion_r1478754855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1075,10 +1075,10 @@ rec {
> 
>       Example:
>         getOutput "dev" pkgs.openssl
> -       => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-dev"
> +       => <<derivation /nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-dev>>

The issue is that while the returned value is technically a derivation, it is also an attribute set with `outputName` and `outPath` attributes changed, compared to the original package.

So while the following it technically correct output, it is useless since it will be the same for all outputs:

```suggestion
       => «derivation /nix/store/1c40mjrwhm1nmq0xa539mlsvmrd90l81-openssl-3.0.12.drv»
```

Maybe we should instead change the example code to have it stringify the attribute set:

```nix
"${lib.getOutput "dev" pkgs.openssl}"
```
