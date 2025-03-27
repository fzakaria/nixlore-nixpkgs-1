From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.10.4 -> 0.11.0
Date: Thu, 27 Mar 2025 14:20:39 +0000
Message-ID: <393390.c2758238272@nixpkgs.nixlore.dev>
In-Reply-To: <393390@nixpkgs.nixlore.dev>
References: <393390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393390#issuecomment-2758238272
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we lost internationalisation as was mentioned on release notes https://neovim.io/news/2025/03
> 
> try export LANG=fr_FR.utf8 for instance on a commit before the update and you have the UI in French.
> 
> After this commit not anymore. This fixes it
> 
> ```
> diff --git i/pkgs/by-name/ne/neovim-unwrapped/package.nix w/pkgs/by-name/ne/neovim-unwrapped/package.nix
> index abacc9f3c53d..aeb8b711cd14 100644
> --- i/pkgs/by-name/ne/neovim-unwrapped/package.nix
> +++ w/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -201,6 +201,7 @@ stdenv.mkDerivation (
>          # That's because all dependencies were found and
>          # third-party/CMakeLists.txt is not read at all.
>          (lib.cmakeBool "USE_BUNDLED" false)
> +        (lib.cmakeBool "ENABLE_TRANSLATIONS" true)
>        ]
>        ++ (
>          if lua.pkgs.isLuaJIT then
> ```
> 
> > Is this file superior to [this ZSH distributed file](https://gitlab.com/zsh-org/zsh/-/blob/67d4bf5bb936a5b95160410b4790f2bf4113c75f/Completion/Unix/Command/_vim)? I think not. I wonder why upstream decided to maintain that by themselves.
> 
> As the ecosystem is overwhelmingly designed, software is responsible to provide its autocompletion. I think it makes sense not to have to wait for a zsh update (which I believe releases less than neovim) to obtain the new flags autocompleted. I added the zsh autocompletion as a matter of fact. I didn't copy the zsh's one because it seemed a tad messy and I was maybe secretly hoping to nerdsnipe someone into improving it. It's probably fine not to bundle it here but I hope that some zsh expert can improve it :)

Thanks for the heads up @teto ! Can you make a PR?
