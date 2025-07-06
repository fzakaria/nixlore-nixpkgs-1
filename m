From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sun, 06 Jul 2025 11:25:58 +0000
Message-ID: <421115.rc2188197217@nixpkgs.nixlore.dev>
In-Reply-To: <421115.patch.7b9606965db1@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.patch.7b9606965db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2188197217
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -95,6 +95,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    #      > /nix/store/[...]-gcc-15.1.0/include/c++/15.1.0/cstddef:81:21: error: redefinition of 'struct std::__byte_operand<unsigned char>'
> +    #      >    81 |   template<> struct __byte_operand<unsigned char> { using __type = byte; };
> +    #      >       |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +    #      > /nix/store/[...]-gcc-15.1.0/include/c++/15.1.0/cstddef:78:21: note: previous definition of 'struct std::__byte_operand<unsigned char>'
> +    #      >    78 |   template<> struct __byte_operand<bool> { using __type = byte; };
> +    #
> +    ++ [
> +      "cf_cv_type_of_bool=bool"

OK, this breaks on GCC<15 unfortunately.

Perhaps we have to make an exception here and gate this behind a `lib.optionals`?
Or do you think of another workaround to fix this? :thinking:

Alternatively see https://gitlab.archlinux.org/archlinux/packaging/packages/ncurses/-/issues/3, there seems to be an upstream fix for this?
