From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for name change from: gnome.gnome-backgrounds to: gnome-backgrounds
Date: Sun, 04 Aug 2024 12:04:43 +0000
Message-ID: <332210.c2267518463@nixpkgs.nixlore.dev>
In-Reply-To: <332210@nixpkgs.nixlore.dev>
References: <332210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332210#issuecomment-2267518463
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have some spare time, feel free to help. It is pretty easy:

1. `nixfmt pkgs/desktops/gnome/misc/gnome-foo/default.nix` (format for [by-name](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax))
2. `git commit -a -m 'gnome.gnome-foo: Format with nixfmt` (this needs to be a separate commit from moving the file so that git history tracking can match the move)
3. `git mv pkgs/desktops/gnome/misc/gnome-foo/{default,package}.nix`
4. `git mv pkgs/desktops/gnome/misc/gnome-foo pkgs/by-name/gn/`
5. Remove entry in `pkgs/desktops/gnome/default.nix` and add alias to the bottom.
6. Find any references in Nixpkgs (e.g. using `rg gnome-foo`) and replace them with top-level.
7. `git commit -a -m 'gnome-foo: Move from gnome scope to top-level`
