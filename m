From: "savalet" <savalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winbox4: crashes on Wayland du to missing dependencies
Date: Sun, 01 Jun 2025 21:18:04 +0000
Message-ID: <408853.c2927916342@nixpkgs.nixlore.dev>
In-Reply-To: <408853@nixpkgs.nixlore.dev>
References: <408853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408853#issuecomment-2927916342
X-GitHub-Login: savalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I can't reproduce the bug you're experiencing, winbox4 works on Wayland. Here's the environment I'm testing with:
```bash
$ env|grep XDG_SESS
XDG_SESSION_TYPE=wayland
XDG_SESSION_CLASS=user
XDG_SESSION_ID=3
```

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.11 (Xantusia), 25.11.20250531.910796c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/dax78flrvcdir20swzlcm64va09nh5x8-source`
```

Winbox logs:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#winbox4
NixOS: Probing WinBox 3 data path at /home/savalet/.wine...
NixOS: Probing WinBox 3 data path at /home/savalet/.local/share/winbox/wine...
NixOS: WinBox 3 data not found. Skipping automatic migration.
Warning: QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: Windows, Fusion (:0, )
APP,INFO: version: "4.0beta20"
APP,INFO: loading addrs db from: "/home/savalet/.local/share/MikroTik/WinBox/Addresses.cdb"
PERS,WARN: read ERROR OPENING "No such file or directory" "/home/savalet/.local/share/MikroTik/WinBox/Addresses.cdb"
APP,INFO: loading failed ""
APP,UPDATE: version fetched: "4.0beta21"
APP,UPDATE: new version available, fetching changelog
UPDATE,ERR: open error target dir: "Read-only file system"
APP,INFO: app about to quit
PERS,INFO: saving data to "/home/savalet/.local/share/MikroTik/WinBox/settings.cfg.viw2"
```
