From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xkeyboard_config: eu keyboard layout not available
Date: Thu, 19 Jun 2025 20:13:54 +0000
Message-ID: <411484.c2989075388@nixpkgs.nixlore.dev>
In-Reply-To: <411484@nixpkgs.nixlore.dev>
References: <411484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411484#issuecomment-2989075388
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure it worked before? I just checked and there is no `nodeadkeys` variant for the `eu` layout, neither in NixOS 25.05 nor 24.11.
```
$ nix build -f channel:nixos-24.11 xorg.xkeyboardconfig
$ set -x XKB_CONFIG_ROOT result/etc/X11/xkb/
$ setxkbmap eu -option caps:escape -variant nodeadkeys
Error loading new keyboard description
```
