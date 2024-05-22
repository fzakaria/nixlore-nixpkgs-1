From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 21:42:02 +0000
Message-ID: <312268.c2125806330@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2125806330
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All clear:

## Reason

Accroding to https://github.com/ValveSoftware/steam-for-linux/issues/10422

> The steamwebhelper (Steam UI) in the beta client is using a vaguely Flatpak-like container (the same Steam Linux Runtime containers used by Proton, Dota 2, CS2) to get a consistent library stack and runtime environment across all Linux distros

> It isn't currently possible to override files in /etc in the Steam Linux Runtime container

That's why `fonts.fontconfig` not work —— we all use nixosModules. And earlier a user, who uses home-manager only for all fonts and steam, told me that steam has been working on her computer.

That's also the reason of a weard error we have already noticed but ignored earlier:

`[pid 11930] access("/etc/fonts/local.conf", R_OK) = -1 ENOENT (No such file or directory)`

> The container that is now used to run the steamwebhelper is meant to have behaviour similar to Flatpak: it will find fonts in /usr/share/fonts and ~/.local/share/fonts automatically, but those fonts will only be used if an application asks for them by name.

That's why providing font packages to FHSenv works, it links all font files to the fake path `/usr/share/fonts`

## Solution

1. Providing only one font package to FHSenv, that would work, but may not satisfied all users, especially East Asian users who would like to use multi fonts for cmn, jp, even emoji.
2. Linking all `fonts.packages` into FHSenv, by default to at least barely works out of the box. Document it somewhere to teach user how to write the fontconfig in their own home directory, may could linkage with home-manager. But it's hard to warn CJK users precisely, without bothering the latin world.
3. Pass font-config by environment variable, but causes steam boot loop, issue open upstream https://github.com/ValveSoftware/steam-for-linux/issues/10915

@eclairevoyant What's your opinion?

## To reproduce a working steam

1. Use the HEAD of this PR.
2. `.config/fontconfig/fonts.conf`
      ```xml
      <fontconfig>
      <alias>
      <family>sans-serif</family>
      <prefer>
      <family>Sarasa Gothic SC</family>
      </prefer>
      </alias>
      </fontconfig>
      ```
     change `Sarasa Gothic SC` to your own prefer font
3. start steam
