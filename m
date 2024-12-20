From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.LanguageClient-neovim: move out of vim generated
Date: Fri, 20 Dec 2024 08:11:55 +0000
Message-ID: <366714.rc1893609360@nixpkgs.nixlore.dev>
In-Reply-To: <366714.patch.fbba3cb434a5@nixpkgs.nixlore.dev>
References: <366714@nixpkgs.nixlore.dev> <366714.patch.fbba3cb434a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366714#discussion_r1893609360
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix b/pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  inherit version;
> +  src = LanguageClient-neovim-src;
> +
> +  propagatedBuildInputs = [ LanguageClient-neovim-bin ];
> +
> +  preFixup = ''
> +    substituteInPlace "$out"/autoload/LanguageClient.vim \
> +      --replace "let l:path = s:root . '/bin/'" "let l:path = '${LanguageClient-neovim-bin}' . '/bin/'"

```suggestion
    substituteInPlace "$out"/autoload/LanguageClient.vim \
      --replace-fail \
        "let l:path = s:root . '/bin/'" \
        "let l:path = '${LanguageClient-neovim-bin}' . '/bin/'"
```
