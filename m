From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Mon, 14 Oct 2024 22:07:59 +0000
Message-ID: <348105.c2412417128@nixpkgs.nixlore.dev>
In-Reply-To: <348105@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#issuecomment-2412417128
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @gepbird I updated slightly my PR. I cannot use cargoHash as in your suggested example because this plugin requires some git dependencies.

You're absolutely right, according to [nixpkgs rust documentation](https://github.com/nixos/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md?plain=1#L66-L69), if we have git dependencies we can't have a single `cargoHash` and need to give a full `cargoLock`. In this case we need to vendor the lock file, you can check out [avente-nvim](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vim/plugins/avante-nvim) for reference.

> Anyhow, now when I run `nix-build -A vimPlugins.blink-cmp` I get this error and I'm a bit stuck with it:
> 
> ```nix
> while evaluating attribute 'postInstall' of derivation 'vimplugin-blink-cmp-2024-10-11'
> 
>  at /home/balssh/Projects/nixpkgs/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix:28:16:
> 
>    27|         __structuredAttrs = true;
>    28|         inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
>      |                ^
>    29|
> 
> error: attribute 'name' missing
> ```
> 

The error message doesn't really help here. I noticed before this error appeared (in https://github.com/NixOS/nixpkgs/commit/8fc1d9261c03fc3645b1232843f7149be2aafa56#diff-f1dfa85814fd1fb6e8b26a9c4b4f28585ba1020401c12600e17e781a931daadbR213), there was an `inherit src version;` line in `blink-fuzzy-lib`. Adding that back gets rid of the error, I assume you accidentally deleted it
