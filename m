From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: move configure flags to a separate variable
Date: Sat, 20 Jul 2024 23:58:11 +0000
Message-ID: <317109.rc1685553830@nixpkgs.nixlore.dev>
In-Reply-To: <317109.patch.7c2fa5702400@nixpkgs.nixlore.dev>
References: <317109@nixpkgs.nixlore.dev> <317109.patch.7c2fa5702400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317109#discussion_r1685553830
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -37,12 +37,37 @@ let
> [...]
> +                    else if platform.isMips64 && platform.isLittleEndian then "mips64el"
> +                    else if platform.isPower && platform.is32bit then "ppc"
> +                    else if platform.isPower && platform.is64bit then "ppc64"
> +                    else if platform.isx86_64 then "x86_64"
> +                    else if platform.isx86_32 then "x86"
> +                    else if platform.isS390 && platform.is64bit then "s390x"
> +                    else if platform.isRiscV && platform.is64bit then "riscv64"
> +                    else throw "unsupported cpu ${stdenv.hostPlatform.uname.processor}"}"

```suggestion
                    else throw "unsupported cpu ${platform.uname.processor}"}"
```
