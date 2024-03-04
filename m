From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issues with libinput/dconf/sddm
Date: Mon, 04 Mar 2024 15:14:23 +0000
Message-ID: <293278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293278
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I want `setxkbmap -option ctrl:swapcaps` to work (i.e. exchange my left CTRL and caps lock keys), I want to be able to configure some touchpad options (using libinput ideally) and I also want to be able to use the virtual keyboard when logging in SDDM. Unfortunately, it seems like I can’t find any configuration where this work. For instance, if I enable `libinput`, then `setxkbmap -option ctrl:swapcaps` does not work as intended (both keys are turned into caps lock). This is fixed if I use `programs.dconf.enable = true;` (seems very magic) but then in SDDM I cannot enable the virtual keyboard anymore.

### Steps To Reproduce
Steps to reproduce the behavior:

Add in the configuration:
```
  programs.dconf.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.xkb.layout = "us";
  services.xserver.xkb.variant = "intl";
  services.xserver.libinput = {
    enable = true;
    touchpad = {
      # Very annoying dragLock: when you untouch the device, for a few ms you can still
      # continue the locking...
      tappingDragLock = false;
      disableWhileTyping = true;
      accelSpeed = "0.3";
    };
    mouse = {
      middleEmulation = true;
    };
  };

```

and try to enable the virtual keyboard in sddm. Disable dconf:  `setxkbmap -option ctrl:swapcaps`  stops working as expected (same if you configure it from KDE’s settings; but it seems like sometimes this one fails while setxkbmap works).

### Expected behavior

I would expect `swapcaps` and virtual keyboard to work irrespective of the setting I use. So maybe enable dconf by default and understand why the virtual keyboard stops working? See also the bug I filled in SDDM https://github.com/sddm/sddm/issues/1880 and https://github.com/sddm/sddm/issues/1879

Btw, shouldn’t dconf be automatically enabled by default in KDE since it seems needed for stuff like `ctrl:swapcaps`?

### Notify maintainers

@K900 sorry, you are the last editor of the libinput file and you also modified sddm.

### Metadata

Running NixOs 23.11, 79baff8812a0d68e24a836df0a364c678089e2c7

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293278
