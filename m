From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sun, 06 Jul 2025 15:19:18 +0000
Message-ID: <421115.rc2188390764@nixpkgs.nixlore.dev>
In-Reply-To: <421115.rc2188197217@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.rc2188197217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2188390764
X-GitHub-Login: KAction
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

Idk. This patch worked for master (see logs on sourcehut), but maybe something was broken while rebasing into staging. I'll investigate.
