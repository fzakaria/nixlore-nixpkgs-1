From: "tym2k1" <tym2k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Fri, 03 Apr 2026 21:22:26 +0000
Message-ID: <422331.c4185253696@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-4185253696
X-GitHub-Login: tym2k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered a similiar issue when switching from gnome to niri. I made following workaround which works for me:
```nix
console.keyMap = pkgs.runCommand "patched-keymap" {} ''
  ${pkgs.ckbcomp}/bin/ckbcomp -layout pl > keymap

  sed -e 's/Decr_Console/VoidSymbol/g' \
      -e 's/Incr_Console/VoidSymbol/g' \
      keymap > $out
'';
```

but it's incompatible with `console.useXkbConfig = true;`. Seems like the console specific keybinds might overlap with desktop environment (?)

Edit for clarity:
This is for non-home-manager config so regular NixOS options. Havent tested on home-manager
