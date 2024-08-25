From: "MarkTurney" <MarkTurney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 - Copy within Qemu/KVM guest not transfered to host clipboard
Date: Sun, 25 Aug 2024 09:49:11 +0000
Message-ID: <337207.c2308756181@nixpkgs.nixlore.dev>
In-Reply-To: <337207@nixpkgs.nixlore.dev>
References: <337207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337207#issuecomment-2308756181
X-GitHub-Login: MarkTurney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello K900,

I am using all of the default settings which include these:

```bash
  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
```

The first block of /etc/sddm.conf is:

```bash
[General]
DefaultSession=plasma.desktop
DisplayServer=x11
GreeterEnvironment=LANG=C.UTF-8 QT_WAYLAND_SHELL_INTEGRATION=layer-shell
HaltCommand=/run/current-system/systemd/bin/systemctl poweroff
InputMethod=
Numlock=none
RebootCommand=/run/current-system/systemd/bin/systemctl reboot
```

I have also tried to enable Wayland to see if that would fix the problem, but it did not.

Please tell me if there are any other configuration options that you think might help diagnose or solve the problem.

I appreciate the help K900!
