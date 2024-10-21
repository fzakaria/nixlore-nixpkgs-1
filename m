From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] halide: 16.0.0 -> 18.0.0
Date: Mon, 21 Oct 2024 09:39:34 +0000
Message-ID: <349237.rc1808433708@nixpkgs.nixlore.dev>
In-Reply-To: <349237.patch.a90f538e38bc@nixpkgs.nixlore.dev>
References: <349237@nixpkgs.nixlore.dev> <349237.patch.a90f538e38bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349237#discussion_r1808433708
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -1,101 +1,144 @@
> [...]
> -      --replace 'TARGET_OS_IPHONE && (__IPHONE_OS_VERSION_MIN_REQUIRED < __IPHONE_14_0)' \
> -                '0'
> -  '';
> +  postPatch =
> +    ''
> +      # See https://github.com/halide/Halide/issues/7785
> +      substituteInPlace 'src/runtime/HalideRuntime.h' \
> +        --replace '#if defined(__x86_64__) || defined(__i386__) || defined(__arm__) || defined(__aarch64__)

in future PR, `--replace` is deprecated, consider `--replace-fail`
