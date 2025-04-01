From: "body20002" <body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Tue, 01 Apr 2025 01:36:31 +0000
Message-ID: <372528.c2767812845@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#issuecomment-2767812845
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anninzy try first activate the service, if it doesn't work try `yazi-wrapper.sh` in the `/nix/store/{path-to-termfilechooser}/share/xdg-desktop-portal-termfilechooser`.
You need to have a `config` in `~/.config/xdg-desktop-portal-termfilechooser` and `cmd` that's points to the correct wrapper you need.

you can take the easy route and just 
```bash
rm -rf ~/.config/xdg-desktop-portal-termfilechooser
cp -rv /nix/store/yvd2639qypkkdjkl3c2j8qg6cyfm5mps-xdg-desktop-portal-termfilechooser-0.4.0/share/xdg-desktop-portal-termfilechooser ~/.config
systemctl --user restart xdg-desktop-portal-termfilechooser.service
```
