From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: add onlyBin
Date: Sat, 02 Dec 2023 14:24:40 +0000
Message-ID: <266544.rc1412807693@nixpkgs.nixlore.dev>
In-Reply-To: <266544.patch.035d1e2cf9ce@nixpkgs.nixlore.dev>
References: <266544@nixpkgs.nixlore.dev> <266544.patch.035d1e2cf9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266544#discussion_r1412807693
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -631,6 +631,19 @@ rec {
> [...]
> +
> +    This is useful when your favourite package doesn't have a separate
> +    bin output and other contents of the package's output (e.g. setup
> +    hooks) cause trouble when used in your environment.
> +  */
> +  onlyBin = drv: runCommand "${drv.name}-only-bin" {} ''
> +    mkdir -p $out
> +    ln -s ${drv}/bin $out/bin

```suggestion
    ln -s ${lib.getBin drv}/bin $out/bin
```
