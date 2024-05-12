From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 12 May 2024 11:13:49 +0000
Message-ID: <310978.c2106210672@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#issuecomment-2106210672
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't realized that in my configuration, the gnome-keyring-daemon is manually launched by my window manager (Hyprland):
```
exec-once = [ "${gnome.gnome-keyring}/bin/gnome-keyring-daemon --start --components=secrets,ssh" ];
```
This means that exporting the `SSH_AUTH_SOCK` variable alone isn't sufficient to handle ssh keys inside gnome-keyring. Unless specified with `--components`, only the `secrets` component is run.
Optionals components should be then passed to the wrapper?

There's a [home-manager gnome-keyring module](https://github.com/nix-community/home-manager/blob/44677a1c96810a8e8c4ffaeaad10c842402647c1/modules/services/gnome-keyring.nix#L17) that does this in a similar way, but we're still missing a nixos module

**Update**: These issues may be related; unfortunately, I just discovered them:
https://github.com/NixOS/nixpkgs/pull/284173
https://github.com/NixOS/nixpkgs/issues/166887
