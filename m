From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add 'autowrapRuntimeDeps' to append
Date: Wed, 27 Nov 2024 23:31:19 +0000
Message-ID: <358587.rc1861343176@nixpkgs.nixlore.dev>
In-Reply-To: <358587.rc1861306340@nixpkgs.nixlore.dev>
References: <358587@nixpkgs.nixlore.dev> <358587.rc1861306340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358587#discussion_r1861343176
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -24,6 +24,10 @@ let
>      # to work with nix.
>      # if true, the wrapper automatically appends those snippets when necessary
>      , autoconfigure ? false
> +
> +    # append to PATH runtime deps of plugins
> +    , autowrapRuntimeDeps ? false

if we stop patching the plugins because of this PR, then disabling `autowrapRuntimeDeps` would entail user regressions so you are right we might need to enable it by default straightaway. @mrcjkb would opt-out by default be okay with you ? 
You might see regressions for some plugins where paths would stop being hardcoded. Mixing an apt neovim with a nix plugin would stop working for instance (contrary to today). I beliee it's fine to not support these scenarios since not patching plugins makes maintaining plugins easier, we better respect upstream and it means plugins work on neovim as on other distributions: you can override the dependencies without having to regenerate the whole system
