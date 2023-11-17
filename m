From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Fri, 17 Nov 2023 23:00:32 +0000
Message-ID: <267048.rc1397974041@nixpkgs.nixlore.dev>
In-Reply-To: <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1397974041
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/default.nix b/pkgs/test/nixpkgs-check-by-name/default.nix
> @@ -5,8 +5,10 @@
>    rustfmt,
>    clippy,
>    mkShell,
> +  makeWrapper,
>  }:
>  let
> +  runtimeExprPath = "${./src/eval.nix}";

```suggestion
  runtimeExprPath = ./src/eval.nix;
```

This combined with the `toString` makes the dev environment use the local path. It works this way because paths are a bit weird in Nix, they have two different conversions to strings, one importing them into the store, the other not:

```
nix-repl> builtins.isPath ./src/eval.nix 
true

nix-repl> toString ./src/eval.nix        
"/home/infinisil/src/nixpkgs/pkgs/test/nixpkgs-check-by-name/src/eval.nix"

nix-repl> "${./src/eval.nix}"            
"/nix/store/66mgigg77v3amlnx5iqzjnm0n4m2fdxz-eval.nix"
```
