From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 03:28:56 +0000
Message-ID: <317772.rc1630590341@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630468833@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630590341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -33,7 +34,7 @@ let
>      systems
>      ;
>  
> -  pkgs = packageSet (recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
> +  pkgs = packageSet (recursiveUpdate { inherit system; config.allowUnsupportedSystem = true; } nixpkgsArgs);

I feel like I'm missing something. I can't reproduce your eval failures as you describe them. [This failure](https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630569831) I can only get with `--system aarch64-darwin`, but you're saying you're on `aarch64-linux`?

And I'm specifically asking whether removing the _hardcoded_ part here actually helps making any command work. Please try this:

```
❯ nix-env --version
nix-env (Nix) 2.18.2

❯ nix flake check github:ExpidusOS/nixpkgs/fix/flake-check --no-build --system aarch64-linux
warning: unknown flake output 'htmlDocs'
warning: The check omitted these incompatible systems: aarch64-darwin, armv5tel-linux, armv6l-linux, armv7l-linux, i686-linux, mipsel-linux, powerpc64le-linux, riscv64-linux, x86_64-darwin, x86_64-linux
Use '--all-systems' to check all.

❯ nix flake check github:infinisil/nixpkgs/hardcode --no-build --system aarch64-linux
warning: unknown flake output 'htmlDocs'
warning: The check omitted these incompatible systems: aarch64-darwin, armv5tel-linux, armv6l-linux, armv7l-linux, i686-linux, mipsel-linux, powerpc64le-linux, riscv64-linux, x86_64-darwin, x86_64-linux
Use '--all-systems' to check all.
```

The last command uses the hardcoded `x86_64-linux` on top of your branch: https://github.com/infinisil/nixpkgs/commit/1af88e1976e5e08f86b775686c46825515d2d9d3. And evaluation works just fine with it with `--system aarch64-linux`. So unless you noticed something else that was broken, it doesn't seem to be necessary to remove the hardcoded value.
