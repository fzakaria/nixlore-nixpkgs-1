From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 01:30:41 +0000
Message-ID: <296321.rc1527394236@nixpkgs.nixlore.dev>
In-Reply-To: <296321.patch.b55261221775@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.patch.b55261221775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527394236
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -12,15 +18,31 @@ stdenv.mkDerivation {
> [...]
> -    # C99 compilation fix
> -    # https://github.com/matthewbauer/CoreSymbolication/pull/1
> +    # Add missing symbol definitions needed to build `zlog` in system_cmds.
> +    # https://github.com/matthewbauer/CoreSymbolication/pull/2
>      (fetchpatch {
> -      url = "https://github.com/boltzmannrain/CoreSymbolication/commit/1c26cc93f260bda9230a93e91585284e80aa231f.patch";
> -      hash = "sha256-d/ieDEnvZ9kVOjBVUdJzGmdvC1AF3Jk4fbwp04Q6l/I=";
> +      url = "https://github.com/matthewbauer/CoreSymbolication/pull/2/commits/ae7ac6a7043dbae8e63d6ce5e63dfaf02b5977fe.patch";

```suggestion
      url = "https://github.com/matthewbauer/CoreSymbolication/commit/ae7ac6a7043dbae8e63d6ce5e63dfaf02b5977fe.patch";
```

`https://github.com/matthewbauer/CoreSymbolication/pull/2/commits/ae7ac6a7043dbae8e63d6ce5e63dfaf02b5977fe.patch` is not stable if there is a rebase etc.
