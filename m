From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 20 Jul 2025 11:33:22 +0000
Message-ID: <410056.rc2217773921@nixpkgs.nixlore.dev>
In-Reply-To: <410056.patch.89697286a2c0@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev> <410056.patch.89697286a2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#discussion_r2217773921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cross-stdenv.nix b/pkgs/top-level/cross-stdenv.nix
> @@ -0,0 +1,519 @@
> [...]
> +      )
> +    );
> +
> +  mkSet = platform: {
> +    configs = mkConfigSet platform;
> +    predicated = mkPredicatedSet platform;
> +    libc = mkLibcSet platform;
> +    native = overrideStdenv (

`libc` is singular (although the docs currently say `libcs`) and `configs` is plural.

We only select a single one at any given point, so I think both should be singular.

```suggestion
    config = mkConfigSet platform;
    predicated = mkPredicatedSet platform;
    libc = mkLibcSet platform;
    native = overrideStdenv (
```
