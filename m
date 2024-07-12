From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Fri, 12 Jul 2024 22:48:57 +0000
Message-ID: <323866.rc1676530211@nixpkgs.nixlore.dev>
In-Reply-To: <323866.rc1676484292@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.rc1676484292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1676530211
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -47,31 +51,139 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      else
> +          echo "/tmp"
> +      fi
> +    }
> +
> +    NIX_VCPKG_WRITABLE_PATH=$(get_vcpkg_path)
> +
> +    ${lib.concatMapStringsSep "\n" ({ env, default, ... }: ''${env}=''${${env}-"${default}"}'') argsWithDefault}

We actually use it 4 places at this point. But I am not too sure whether it makes for a good abstraction.

The only thing common between the invocations is that we apply some function for all the arguments with defaults, the function returns a string, and then concatenate with `\n` between. The intent behind the functions are very different. While something like `applyFuncForArgsWithDefaultAndConcat` might save some space, it doesn't save any evaluation time, nor do I think it makes it much clearer to the reader.

But I'd be happy if we could find a better expression
