From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.remote-sshfs-nvim: init at 2024-08-29
Date: Tue, 15 Oct 2024 13:40:31 +0000
Message-ID: <348018.r2369388091@nixpkgs.nixlore.dev>
In-Reply-To: <348018@nixpkgs.nixlore.dev>
References: <348018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348018#pullrequestreview-2369388091
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for you contribution!

When adding a plugin without any overrides, only editing `vim-plugin-names` is fine as the actual nix code code will be generated later when people update all the vim plugins.
However when also adding an override, the the nix code for the plugin must exist in `generated.nix`, otherwise you get an evaluation error like now (see the ofborg-eval check on this PR).

Please commit the generated nix code for this plugin. To generate it, you can run the update script explained in the [nixpkgs vim docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs-adding-new-plugins-to-nixpkgs), however it will try to update all the plugins which will take a long time. To work around this, you can temporarily remove other plugins from `vim-plugin-names`, then run the update script. At the end be sure to only commit your plugin addition.
