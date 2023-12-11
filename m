From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump_syms: fix building with LLVM 16
Date: Mon, 11 Dec 2023 19:55:55 +0000
Message-ID: <273614.rc1423053536@nixpkgs.nixlore.dev>
In-Reply-To: <273614.patch.904913ee1635@nixpkgs.nixlore.dev>
References: <273614@nixpkgs.nixlore.dev> <273614.patch.904913ee1635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273614#discussion_r1423053536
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

Would there be a problem if `workaround` was replaced with the following inside the attribute set of `rustPlatform.BuildRustPackage`?

```nix
# Workaround for https://github.com/nixos/nixpkgs/issues/166205
env.NIX_LDFLAGS = lib.strings.optionalString stdenv.cc.isClang
  "-l${stdenv.cc.libcxx.cxxabi.libName}";

```
