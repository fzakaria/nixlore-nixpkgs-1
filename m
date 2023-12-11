From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump_syms: fix building with LLVM 16
Date: Mon, 11 Dec 2023 20:43:01 +0000
Message-ID: <273614.rc1423103725@nixpkgs.nixlore.dev>
In-Reply-To: <273614.rc1423053536@nixpkgs.nixlore.dev>
References: <273614@nixpkgs.nixlore.dev> <273614.rc1423053536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273614#discussion_r1423103725
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dump_syms/default.nix b/pkgs/development/tools/dump_syms/default.nix
> @@ -17,8 +17,13 @@
>  let
>    pname = "dump_syms";
>    version = "2.2.2";
> +
> +  # Workaround for https://github.com/nixos/nixpkgs/issues/166205
> +  workaround = lib.optionalAttrs stdenv.cc.isClang {
> +    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
> +  };

I wasn't entirely sure if there was some implication on whether `NIX_LDFLAGS` is defined-but-empty vs not being defined at all so I erred on the side of caution (also as it stands right now, the Linux versions do not need to be rebuilt since the environment hasn't changed)
