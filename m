From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Mon, 03 Jun 2024 02:22:05 +0000
Message-ID: <316457.rc1623719260@nixpkgs.nixlore.dev>
In-Reply-To: <316457.rc1623260832@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.rc1623260832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623719260
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix

> > > Huh I just made an interesting discovery, it looks like it's speciifcally the v1.2.0 version of the plugin that's bugged out. I went back to the 1.1.0 version ([which is what my flake includes](https://github.com/NovaViper/NixConfig/blob/main/pkgs/tmux-plugins/nova/default.nix)), and it executes the settings correctly and displays.
> > 
> > 
> > Could you try setting the nova options in [extraConfigBeforePlugins](https://mynixos.com/nixpkgs/option/programs.tmux.extraConfigBeforePlugins) ? Might be the fix
> 
> 👀 I hope that doesn't mean it's completely incompatible with Home-Manager, I got alot of my settings confused via Home-Manager and having to switch all of it over would actually break much of my Home-Manager configurations altogether.

I'd hope that the extraConfig in HM's programs.tmux.plugins is executed before running the plugin... You could check that by looking in your .tmux.conf

And you could review the changes & approve, might make someone with write access more likely to check out and approve this pr
