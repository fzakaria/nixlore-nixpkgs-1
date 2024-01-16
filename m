From: "LemonBreezes" <LemonBreezes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AnyDesk Desktop file broken
Date: Tue, 16 Jan 2024 11:10:40 +0000
Message-ID: <281310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281310
X-GitHub-Login: LemonBreezes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. So I'm running KDE and whenever I try to launch the AnyDesk application, I get the notification:

Launching AnyDesk (Failed)
Could not find the program '/nix/store/a1cic900s29g1hfwv731cm3bsgni7p9i-AnyDesk.desktop/bin/anydesk' 

I have to run `anydesk &` from the terminal to open AnyDesk.

### Notify maintainers

@shyim @cheriimoya 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.9-xanmod1, NixOS, 24.05 (Uakari), 24.05pre571036.9b19f5e77dd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Additional context

Content of /run/current-system/sw/share/applications/AnyDesk.desktop:

```text
[Desktop Entry]
Categories=Network
Exec=/nix/store/a1cic900s29g1hfwv731cm3bsgni7p9i-AnyDesk.desktop/bin/anydesk %u
GenericName=Desktop sharing application, providing remote support and online meetings
Icon=anydesk
Name=AnyDesk
StartupNotify=false
Type=Application
Version=1.4
```

However, that Nix store path only has the desktop file and no binaries. The AnyDesk binary is in
`/nix/store/v7q6b2d1v21dmfhc70h7myh9lxfddrx4-anydesk-6.3.0`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281310
