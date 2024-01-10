From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tmux-fingers
Date: Wed, 10 Jan 2024 22:04:34 +0000
Message-ID: <279999.c1885811511@nixpkgs.nixlore.dev>
In-Reply-To: <279999@nixpkgs.nixlore.dev>
References: <279999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279999#issuecomment-1885811511
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already packaged and available at `tmuxPlugins.fingers`. You can also take a loot at `tmuxPlugins.tmux-thumbs` which seems like a faster rewrite.

All tmux plugins are defined here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/tmux-plugins/default.nix

You can also search them with this command: `nix search nixpkgs tmuxPlugins`

To enable tmux plugins on NixOS, you'll have to use this NixOS option (adding them to `environment.systemPackages` is not enough), taking tmux-fingers as an example:
```nix
programs.tmux.plugins = [ pkgs.tmuxPlugins.fingers ];
```
See `man configuration.nix` and search for `tmux` (by typing `/tmux<enter>`) to see all tmux options.
