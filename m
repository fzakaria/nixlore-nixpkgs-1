From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 10 Jan 2025 01:45:34 +0000
Message-ID: <331011.rc1909661536@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1909661536
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/bintools.nix b/pkgs/development/compilers/zig/bintools.nix
> @@ -0,0 +1,34 @@
> [...]
> +  }
> +  ''
> +    mkdir -p $out/bin
> +    for tool in ar objcopy ranlib; do
> +      makeWrapper "$zig/bin/zig" "$out/bin/${targetPrefix}$tool" \
> +        --add-flags "$tool" \
> +        --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
> +    done

```suggestion
    done
    
    mv $out/bin/${targetPrefix}ld.lld $out/bin/${targetPrefix}ld
```
