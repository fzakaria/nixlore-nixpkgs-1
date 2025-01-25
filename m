From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxpy: 1.6.3 -> 1.6.4
Date: Sat, 25 Jan 2025 15:35:10 +0000
Message-ID: <373098.rc1929564043@nixpkgs.nixlore.dev>
In-Reply-To: <373098.rc1912474002@nixpkgs.nixlore.dev>
References: <373098@nixpkgs.nixlore.dev> <373098.rc1912474002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373098#discussion_r1929564043
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxpy/package.nix b/pkgs/by-name/zx/zxpy/package.nix
> @@ -2,35 +2,25 @@
> [...]
> -  fetchpatch,
>    deterministic-uname,
>  }:
> -
> -python3.pkgs.buildPythonApplication rec {
> +let
> +  version = "1.6.4";
> +in

What do you specifically mean by "reevaluation"?
```nix
rec {
  a = 1;
  b = 2;
  c = a + b;
}
```
is functionally identical to
```nix
let
  a = 1;
  b = 2;
  c = a + b;
in
{
  inherit a b c;
}
```
Yes, it does bring more into the "recursive" context than
```nix
let
  a = 1;
  b = 2;
in
{
  inherit a b;
  c = a + b;
}
```
Thus `rec` is objectively worth than a proper `let in`, not by a lot I would argue, but the aesthetic of such a construct is just, a sore to the eyes.

A middle ground is the `finalAttrs` pattern, where you have to explicitly use `finalAttrs.<attr>` to reference recursed attributes. But it's not supported by `buildPythonApplication` yet....
