From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: improve lpeg patch for darwin
Date: Sat, 26 Oct 2024 15:26:38 +0000
Message-ID: <351423.rc1817870654@nixpkgs.nixlore.dev>
In-Reply-To: <351423.rc1817859372@nixpkgs.nixlore.dev>
References: <351423@nixpkgs.nixlore.dev> <351423.rc1817859372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351423#discussion_r1817870654
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -1,70 +1,101 @@
> [...]
> +      if stdenv.hostPlatform.isDarwin then
> +        let
> +          luaLibDir = "$out/lib/lua/${lib.versions.majorMinor luapkgs.lua.luaversion}";
> +        in
> +        (luapkgs.lpeg.overrideAttrs (oa: {
> +          preConfigure = ''
> +            # neovim wants clang .dylib
> +            sed -i makefile -e "s/CC = gcc/CC = clang/"

I guess that this is not too important, because building twice `lpeg` with the same `makefile` gives two different binaries.
So I guess that it is fine to go with this new `substituteInPlace`-only implem.
