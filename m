From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium does not show file dialogs under Sway
Date: Fri, 20 Oct 2023 12:26:51 +0000
Message-ID: <262286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262286
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Chromium does not show file dialogs under sway.  `/run/current-system/sw/share/xdg-desktop-portal/portals/gtk.portal` has:
```

[portal]
DBusName=org.freedesktop.impl.portal.desktop.gtk
Interfaces=org.freedesktop.impl.portal.FileChooser;org.freedesktop.impl.portal.Print;org.freedesktop.impl.portal.Notification;org.freedesktop.impl.portal.Inhibit;org.freedesktop.impl.portal.Access;org.freedesktop.impl.portal.Account;org.freedesktop.impl.portal.Email;org.freedesktop.impl.portal.DynamicLauncher;org.freedesktop.impl.portal.Lockdown;
UseIn=gnome
``` 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have Gnome, Sway and Chromium installed (I am also running gdm and i3).
2. Login into a Sway session.
3. Launch Chromium and try to "Save as" an image or page. Or try to upload a file somewhere.
4. The file dialog won't show up.

### Expected behavior
For a file dialog to show up.

### Additional context
I temporally fixed this behavior on my local PC forcing `UseIn=gnome;sway`:
```
nixpkgs.overlays = [ (self: super: {
  xdg-desktop-portal-gtk = super.xdg-desktop-portal-gtk.overrideAttrs {
    postInstall = ''
      sed -i 's/UseIn=gnome/UseIn=gnome;sway/' $out/share/xdg-desktop-portal/portals/gtk.portal
    '';
  };
} ) ];
```

but this is really ugly and dirty.


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                4m 39s todo 8
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231019.8d77279`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"home-manager, nixos, nixpkgs, sops-nix"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

EDIT: 
running: Chromium Version 118.0.5993.70 (Official Build) (64-bit) from `/nix/store/ykq2may73q4gvw6rdbrsngdnw98cwpbg-chromium-118.0.5993.70/bin/chromium`  (in case someone needs to compare hash).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262286
