From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump_syms: fix building with LLVM 16
Date: Mon, 11 Dec 2023 20:57:51 +0000
Message-ID: <273614.rc1423119859@nixpkgs.nixlore.dev>
In-Reply-To: <273614.rc1423053536@nixpkgs.nixlore.dev>
References: <273614@nixpkgs.nixlore.dev> <273614.rc1423053536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273614#discussion_r1423119859
X-GitHub-Login: onemoresuza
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

I see. I do not have the knowledge to know if `NIX_LDFLAGS` as `""` may cause any different behavior than `NIX_LDFLAGS` unset.
