From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: use system jemalloc
Date: Tue, 23 Apr 2024 03:40:26 +0000
Message-ID: <305996.rc1575601055@nixpkgs.nixlore.dev>
In-Reply-To: <305996.patch.ee9b29d17f33@nixpkgs.nixlore.dev>
References: <305996@nixpkgs.nixlore.dev> <305996.patch.ee9b29d17f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305996#discussion_r1575601055
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -25,7 +26,8 @@ rustPlatform.buildRustPackage rec {
>    env.YAZI_GEN_COMPLETIONS = true;
>  
>    nativeBuildInputs = [ installShellFiles ];
> -  buildInputs = lib.optionals stdenv.isDarwin [ Foundation ];
> +  buildInputs = lib.optionals stdenv.isDarwin [Foundation]
> +                ++ lib.optionals (!stdenv.isDarwin) [rust-jemalloc-sys];

It looks like `rust-jemalloc-sys` is also available on darwin, maybe we can make it always be used?

```suggestion
  buildInputs = [ rust-jemalloc-sys ] ++ lib.optionals stdenv.isDarwin [ Foundation ];
```
