From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add 'autowrapRuntimeDeps' to append
Date: Wed, 27 Nov 2024 23:23:33 +0000
Message-ID: <358587.rc1861339454@nixpkgs.nixlore.dev>
In-Reply-To: <358587.rc1861306340@nixpkgs.nixlore.dev>
References: <358587@nixpkgs.nixlore.dev> <358587.rc1861306340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358587#discussion_r1861339454
X-GitHub-Login: PerchunPak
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

I don't see a reason for changing plugins to use `runtimeDeps` in a subsequent PR. We can do it here to tackle problems before merging the feature. Unless you don't want to do this right now

But yeah, we can keep it opt-in for now, though I doubt someone would use opt-in undocumented features outside of [@]NixOS/neovim team
