From: "immindich" <immindich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting `xserver.autorun` to false no longer prevents a display manager from starting
Date: Tue, 14 May 2024 15:43:24 +0000
Message-ID: <311683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311683
X-GitHub-Login: immindich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In stable, setting `services.xserver.autorun = false` in my NixOS config prevented my display manager from starting automatically. I could then start the display manager manually by running `systemctl start display-manager.service`. I just upgraded to unstable and this no longer works. I think this may be because of [this line](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/xserver.nix#L642) in the xserver module.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Include the following in your NixOS config:
```  
services.xserver = {
  enable = true;
  autorun = false;
};
```
2. Rebuild and reboot. A display manager will automatically start. If no display manager is explicitly enabled, this will be LightDM.

### Expected behavior
System boots to the console.

### Notify maintainers

@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05pre623656.f1010e0469db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311683
