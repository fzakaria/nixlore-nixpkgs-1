From: "incansvl" <incansvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The KDE 6(.1) package lacks an option to set the default keyboard layout
Date: Fri, 16 Aug 2024 23:54:18 +0000
Message-ID: <335268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335268
X-GitHub-Login: incansvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I just switched from a default X11/Gnome installation of NixOS to KDE 6.1 and Wayland from the unstable channel.

The NixOS installer sets the default keyboard map for the tty console and then the Gnome DE (and GDDM?) in configuration.nix with these lines-

```
 # Configure console keymap
  console.keyMap = "uk";

# Configure keymap in X11
  services.xserver = {
    layout = "gb";
    xkbVariant = "";
  };
```

After switching to KDE 6.1 and Wayland the keyboard layout defaults back to "en-us" (US layout) for both the SDDM display manager and the KDE environment. The `services.xserver.layout `option has no effect as (I assume) it is X11-specific.

There do not appear to be directives available for KDE/Wayland/SDDM to set the keyboard map declaratively?

Note much of the online discussions on the subject of keyboard locale setting are older and refer to X11-specific tools and configuration files that I assume are not relevant to a Wayland-based environment.

### Steps To Reproduce

1. Set up a basic Nixos system with Gnome
2. Switch (as of Aug 2024) to the "unstable" channel
3. Switch to KDE 6.1/SDDM by removing all the Gnome and X11 lines from `configuration.nix` and replacing them with:

```
  # == KDE Plasma 6 / Wayland ==
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;
```

4. The display manager and KDE desktop will default to the "en_us" keyboard layout, even though (in my case) the system `defaultLocale` is set to  "en_GB.UTF-8";

### Expected behavior
There should be options something like: `services.desktopManager.plasma6.keymap` and `services.displayManager.sddm.keymap` available. (Note the SDDM keymap would ideally follow the plasma6 setting, unless explicitly set to a different value)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The keyboard layout can be set in KDE interactively by creating a keyboard map in `System Settings/Keyboard/Layouts`, however to get that far you (obviously) need to have successfully logged in. A keyboard layout mismatch after a DE change and reboot can leave the user unable to enter their password correctly to log in, and not understanding why.

### Notify maintainers

@NixOS/qt-kde 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335268
