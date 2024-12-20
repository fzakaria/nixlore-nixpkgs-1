From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-markdown-composer: move out of vim generated
Date: Fri, 20 Dec 2024 07:46:03 +0000
Message-ID: <366721.rc1893584913@nixpkgs.nixlore.dev>
In-Reply-To: <366721.patch.1a6af999371b@nixpkgs.nixlore.dev>
References: <366721@nixpkgs.nixlore.dev> <366721.patch.1a6af999371b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366721#discussion_r1893584913
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-markdown-composer/default.nix b/pkgs/applications/editors/vim/plugins/vim-markdown-composer/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "vim-markdown-composer";
> +  inherit version src;
> +
> +  preFixup = ''
> +    substituteInPlace "$out"/after/ftplugin/markdown/composer.vim \
> +      --replace "s:plugin_root . '/target/release/markdown-composer'" \
> +      "'${vim-markdown-composer-bin}/bin/markdown-composer'"
> +  '';

```suggestion
  preFixup = ''
    substituteInPlace "$out"/after/ftplugin/markdown/composer.vim \
      --replace-fail \
        "s:plugin_root . '/target/release/markdown-composer'" \
        "'${vim-markdown-composer-bin}/bin/markdown-composer'"
  '';
```
