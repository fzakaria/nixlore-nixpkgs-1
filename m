From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alias render-markdown is still in vim-plugins
Date: Fri, 27 Sep 2024 23:35:11 +0000
Message-ID: <344918.c2380285396@nixpkgs.nixlore.dev>
In-Reply-To: <344918@nixpkgs.nixlore.dev>
References: <344918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344918#issuecomment-2380285396
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this on the latest commit of master gives a clear error message:
```console
nixpkgs ❯ nix build nixpkgs/efabdd83aaa48154cb63515771c435f36adb7d24#vimPlugins.render-markdown    
error:
       … while evaluating a branch condition

         at /nix/store/swglahv58a7hlg4rrakc4frxn8p93i3g-source/pkgs/applications/editors/vim/plugins/aliases.nix:17:5:

           16|   removeDistribute = alias:
           17|     if lib.isDerivation alias then
             |     ^
           18|       lib.dontDistribute alias

       … while evaluating a branch condition

         at /nix/store/swglahv58a7hlg4rrakc4frxn8p93i3g-source/pkgs/applications/editors/vim/plugins/aliases.nix:10:5:

            9|   removeRecurseForDerivations = alias:
           10|     if alias.recurseForDerivations or false then
             |     ^
           11|       lib.removeAttrs alias ["recurseForDerivations"]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: render-markdown was renamed to render-markdown-nvim on 2024-09-16. Please update to render-markdown-nvim.
```
And `vimPlugins.render-markdown-nvim` builds.
