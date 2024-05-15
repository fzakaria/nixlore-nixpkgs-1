From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync first start GUI can't open web browser to setup account, no icon on panel
Date: Wed, 15 May 2024 21:26:48 +0000
Message-ID: <264124.c2113482793@nixpkgs.nixlore.dev>
In-Reply-To: <264124@nixpkgs.nixlore.dev>
References: <264124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264124#issuecomment-2113482793
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! An update here: I have confirmed as I suspected that this was a XDG Portals integration issue. Eventually I resolved it by making sure the relevant configuration was added to the `/etc/nixos/configuration.nix` file. I wish this was better documented somewhere...

```
# XDG Portal
xdg.portal.enable = true;
xdg.portal.xdgOpenUsePortal = true; #  This will make `xdg-open` use the portal to open programs, which resolves bugs involving programs opening...
```

I  am now updated to the following with the above XDG Portal configuration and Insync now opens fine the web browser to proceed with authentication of the Cloud accounts:

**Operating System:** NixOS 24.05
**KDE Plasma Version:** 6.0.4
**KDE Frameworks Version:** 6.1.0
**Qt Version:** 6.7.0
**Kernel Version:** 6.8.9 (64-bit)
**Graphics Platform:** Wayland

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05pre621993.25865a40d14b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$ insync version
3.8.7.50516
```

⚠️ Still missing is the insync systray icon. Insync works on the systray but the icon is empty/blank. Any help here?
