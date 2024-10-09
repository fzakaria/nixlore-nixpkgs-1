From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: add nvimRequireChecks
Date: Wed, 09 Oct 2024 14:25:02 +0000
Message-ID: <347398.rc1793629368@nixpkgs.nixlore.dev>
In-Reply-To: <347398.rc1793067675@nixpkgs.nixlore.dev>
References: <347398@nixpkgs.nixlore.dev> <347398.rc1793067675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347398#discussion_r1793629368
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -227,7 +249,8 @@ in
>          substituteInPlace "$out"/plugin/clang_complete.vim \
>            --replace "let g:clang_library_path = ''
>        + "''"
> -      + ''        " "let g:clang_library_path='${llvmPackages.libclang.lib}/lib/libclang.so'"
> +      + ''
> +        " "let g:clang_library_path='${llvmPackages.libclang.lib}/lib/libclang.so'"

This PR and master both produce:
```vim
if !exists('g:clang_library_path')
  let g:clang_library_path='/nix/store/p3bv60x7rzlnfz7ms7i1rm5ps0481idg-clang-18.1.8-lib/lib/libclang.so'
endif
```
