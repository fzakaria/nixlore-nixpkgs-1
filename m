From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: Use vendored statically linked libck
Date: Tue, 14 May 2024 12:23:12 +0000
Message-ID: <309564.rc1599934744@nixpkgs.nixlore.dev>
In-Reply-To: <309564.patch.2df7707d2b0d@nixpkgs.nixlore.dev>
References: <309564@nixpkgs.nixlore.dev> <309564.patch.2df7707d2b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309564#discussion_r1599934744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
> @@ -33,11 +32,28 @@ stdenv.mkDerivation rec {
> [...]
> +          'COMPILER=`./.1 2> /dev/null`' \
> +          "COMPILER=gcc" \
> +        --replace \
> +          'PLATFORM=`uname -m 2> /dev/null`' \
> +          "PLATFORM=${stdenv.hostPlatform.parsed.cpu.name}"
> +    substituteInPlace \
> +      third_party/concurrency_kit/ck/src/Makefile.in \
> +        --replace \

```suggestion
        --replace-fail \
```
