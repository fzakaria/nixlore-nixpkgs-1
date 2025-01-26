From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux-which-key: Doesn't work without "xdg-enable" config set
Date: Sun, 26 Jan 2025 23:01:27 +0000
Message-ID: <376560.c2614625097@nixpkgs.nixlore.dev>
In-Reply-To: <376560@nixpkgs.nixlore.dev>
References: <376560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376560#issuecomment-2614625097
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@NovaViper](https://github.com/NovaViper) might be worth patching the source in nixpkgs so the default config works out of the box. Enabling XDG as the default should load the example config. Probably a simple enough substitute in place call.

That's the problem, I hadn't been able to figure out how to force the plugin.sh.tmux file to use the example config included in the repo. It works perfectly fine when you use the home-manager module but it breaks completely when you try to manually declare the plugin al la
```
    programs.tmux.plugins = with pkgs.tmuxPlugins; [
      {
        plugin = tmux-which-key;
        extraConfig = ''
          #set -g @tmux-which-key-xdg-enable 1;
          set -g @tmux-which-key-disable-autobuild 1
          #set -g @tmux-which-key-xdg-plugin-path "tmux/plugins/tmux-which-key"
        '';
      }
];
```
