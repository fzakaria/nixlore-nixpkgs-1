From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji-wayland: init
Date: Tue, 11 Mar 2025 00:09:49 +0000
Message-ID: <388852.c2712126634@nixpkgs.nixlore.dev>
In-Reply-To: <388852@nixpkgs.nixlore.dev>
References: <388852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388852#issuecomment-2712126634
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NB: the selector argument does not allow to change this at runtime:
```
$ nix run nixpkgs#rofimoji -- --selector /nix/store/a7m57kdzzw7r3z8vpp6lnql9rcpc80l8-rofi-1.7.8+wayland1/bin/rofi
usage: rofimoji [-h] [--version] [--action [ACTION ...]] [--skin-tone {neutral,light,medium-light,moderate,dark brown,black,ask}] [--files FILE [FILE ...]] [--prompt PROMPT] [--selector-args SELECTOR_ARGS]
                [--max-recent MAX_RECENT] [--no-frecency] [--only-official] [--hidden-descriptions] [--use-icons] [--selector {rofi,wofi,fuzzel,dmenu,tofi,bemenu,wmenu}] [--clipboarder {xsel,xclip,wl-copy}]
                [--typer {xdotool,wtype}] [--keybinding-copy KEYBINDING_COPY] [--keybinding-type KEYBINDING_TYPE] [--keybinding-clipboard KEYBINDING_CLIPBOARD] [--keybinding-unicode KEYBINDING_UNICODE]
                [--keybinding-copy-unicode KEYBINDING_COPY_UNICODE]
rofimoji: error: argument --selector: invalid choice: '/nix/store/a7m57kdzzw7r3z8vpp6lnql9rcpc80l8-rofi-1.7.8+wayland1/bin/rofi' (choose from rofi, wofi, fuzzel, dmenu, tofi, bemenu, wmenu)
```

Also, maybe we could turn `x11Support = false` here, I don't have opinions on that.
