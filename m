From: "jooooscha" <jooooscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard layout not set after updating to 23.11
Date: Fri, 22 Dec 2023 17:20:32 +0000
Message-ID: <276086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276086
X-GitHub-Login: jooooscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After updating my flake inputs of nixpkgs to use the 23.11 branch, my keyboard layout (de) is not set after reboot.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update inputs to 23.11
2. set `services.xserver.xkb.layout = "de"`
3. issue `nixos-rebuild switch --flake ...`
4. reboot
5. keyboard layout is set to us and not to de

### Expected behavior

keyboard layout set to selected layout. In my case "de"

### Additional context

I checked that the `/etc/X11/xorg.conf.d/00-keyboard.conf` file is written, but appearently not read.
I am not too deep into the X11 configs, therefore I don't have any clue where to start debugging.

Additionaly, I tried using the same kernel as I have in my last working config (6.6.0), but no change.

### Notify maintainers

As the file is, as far as I can tell, written correctly, I am not sure which part of nixpkgs is faulty.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

![image](https://github.com/NixOS/nixpkgs/assets/57965027/2df45391-942c-49d0-9ed1-10bf45ac7315)

(Sorry, for the screenshot, I started the system in a vbox and could find out how to mirror the clip board. However, I did have the same error on real hardware, so the vm is not the cause of the issue)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276086
