From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma6 plasmashell: task manager icons break with nixos rebuild
Date: Mon, 01 Jul 2024 19:12:52 +0000
Message-ID: <322023.c2200846149@nixpkgs.nixlore.dev>
In-Reply-To: <322023@nixpkgs.nixlore.dev>
References: <322023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322023#issuecomment-2200846149
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug occurs if an application is not running and gets added from the apps menu. If you have a running application and pin it by right clicking its taskbar icon, it will get added without the absolute path.

For example, this is `steam` pinned from the apps menu:
```
launchers=…,file:///nix/store/2i5vsb5gqcy49yv5hy61xz19igzm77dd-system-path/share/applications/steam.desktop
```

And this is pinned using the taskbar icon menu:
```
launchers=…,applications:steam.desktop                              
```

This `applications:` syntax seems to be the most sensible to use as it doesn't depend on any paths and would work for stuff installed via `home-manager` and whatnot as well. Could we patch some KDE package to make it use desktop file names only?
