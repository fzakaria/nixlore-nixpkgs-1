From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trouble using zsh plugins
Date: Tue, 21 May 2024 15:58:35 +0000
Message-ID: <268985.c2122950585@nixpkgs.nixlore.dev>
In-Reply-To: <268985@nixpkgs.nixlore.dev>
References: <268985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268985#issuecomment-2122950585
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That HM config doesn't look right. You'll need something like this:
```nix
{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    plugins = [ 
      rec { # rec makes things a bit easier to read
        name = "history-search-multi-word";
        src = pkgs.zsh-history-search-multi-word;
        file = "share/zsh/zsh-${name}/${name}.plugin.zsh";
      }
    ];
  };
}
```

Further reading:
* [HM's docs on the option](https://nix-community.github.io/home-manager/options.xhtml#opt-programs.zsh.plugins)
* [My dotfiles, which have a few working examples you might find helpful](https://github.com/tomodachi94/dotfiles/blob/main/home/common/zsh/plugins.nix)
