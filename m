From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris can't run games with ProtonGE installed from ProtonUpQt
Date: Tue, 28 Jan 2025 19:43:09 +0000
Message-ID: <372422.c2619909670@nixpkgs.nixlore.dev>
In-Reply-To: <372422@nixpkgs.nixlore.dev>
References: <372422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372422#issuecomment-2619909670
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heroic works with no issues utilizing all of the above package sources when added to the FHSenv.

Heroic uses `umu-run` from the PATH, id doesn't try to install its own.

If lutris is installing its own umu to `~/.local/share/lutris/runtime/umu`, then it's not surprising that installing different umu packages has no effect.

Again, I'm not really familiar with lutris, nor how it is packaged.
cc lutris maintainers: @Madouura @Steinhagen

> I symlinked whatever the output is from `whereis umu-launcher`

I wouldn't necessarily be confident that `which umu-launcher` relates to a specific package. You're relying on having rebuilt your system and rebooted into the new environment.

For testing purposes, it'd be simpler to build a specific package, and then use `realpath result/bin/umu-run` as your `~/.local/share/lutris/runtime/umu/umu-run` symlink target.

```sh
# E.g. for the nixpkgs package
nix build nixpkgs#umu-launcher
mkdir -p rm ~/.local/share/lutris/runtime/umu
rm ~/.local/share/lutris/runtime/umu/umu-run
ln -s "$(realpath ./result/bin/umu-run)" ~/.local/share/lutris/runtime/umu/umu-run
```

Can repeat the same thing for other packages, e.g.
```sh
nix build 'github:Open-Wine-Components/umu-launcher?dir=packaging/nix'
mkdir -p rm ~/.local/share/lutris/runtime/umu
rm ~/.local/share/lutris/runtime/umu/umu-run
ln -s "$(realpath ./result/bin/umu-run)" ~/.local/share/lutris/runtime/umu/umu-run
```
