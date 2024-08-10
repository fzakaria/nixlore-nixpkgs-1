From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing KDE Plasma 6 breaks existing GNOME installation
Date: Sat, 10 Aug 2024 18:30:11 +0000
Message-ID: <333747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333747
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I had a GNOME installation (enabled with `services.xserver.desktopManager.gnome.enable = true`, `services.xserver.displayManager.gdm.enable = true`, and `services.xserver.displayManager.gdm.wayland = true`). I installed an additonal KDA Plasma 6 session (`services.desktopManager.plasma6.enable = true`, `programs.ssh.askPassword = lib.mkForce "${pkgs.seahorse}/libexec/seahorse/ssh-askpass"`) to test it out.

Doing so changed my GNOME window decorations and cursor, and reset my GNOME settings, even when in the GNOME session rather than the KDE Plasma session.

Obviously, as that wouldn't work for me, I disabled the Plasma session. But after rebooting, even more stuff broke. The window decorations didn't revert, and the cursor is literally a white box.

### Steps To Reproduce

See bug description.

### Expected behavior

No breakage

### Screenshots

While plasma was installed:

TODO

Post-plasma removal:

![image](https://github.com/user-attachments/assets/971adc4b-0245-4f01-8d75-a573badcd630)

![image](https://github.com/user-attachments/assets/70dd022b-89b0-4f70-8819-4ec9835bc1d0)

(That white dot is my cursor)

### Additional context

*N.A.*

### Notify maintainers

~~@eclairevoyant~~, @K900, @SuperSandro2000, @jtojnar, @wegank (no module `meta.maintainers`, so notified last touchers; unsubscribe if you have nothing to do with either).

### Metadata

TODO. Currently writing this on my laptop.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console

~ 
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/5l559nrcq7fjln2paikiscgcd32ciky2-source`


~ took 14s 
❯ 

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333747
