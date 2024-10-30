From: "hurricanehrndz" <hurricanehrndz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: improve lpeg patch for darwin
Date: Wed, 30 Oct 2024 14:57:25 +0000
Message-ID: <351423.rc1822815087@nixpkgs.nixlore.dev>
In-Reply-To: <351423.rc1817859372@nixpkgs.nixlore.dev>
References: <351423@nixpkgs.nixlore.dev> <351423.rc1817859372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351423#discussion_r1822815087
X-GitHub-Login: hurricanehrndz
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

Actually the makefile is really only used for Darwin, see previous PRs to this file. The linux targets are actually artifacts from the rockspec. Hence why we have to remove `lpeg.so` 

So yeah ` sed -i makefile -e '/^linux:$/ {N; d;}'` this is not really required.
