From: "phillipzink" <phillipzink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cinnamon-desktop: printer applet in taskbar not functioning
Date: Fri, 07 Feb 2025 15:39:59 +0000
Message-ID: <380117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380117
X-GitHub-Login: phillipzink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Problem: printers@cinnamon.org spice applet doesn't seem to do anything.

Hints at solution: I was able to download and install the printers@linux-man applet from the cinnamon applets program. This could be a fork of printers@cinnamon?  I was able to get it working by editing: /home/user/.local/share/cinnamon/applets/printers@linux-man/applet.js

Search: /usr/bin/lpstat
Replace: /run/current-system/sw/bin/lpstat

Search: /usr/bin/lpq
Replace: /run/current-system/sw/bin/lpq

Log out and back in. Now there are 2 seemingly identical printer applets, but one works and one doesn't, so I removed the non-functioning printers@cinnamon one.

### Steps to reproduce

Enabling printers with this in configuration.nix let's me print and manage printers, but nothing happens when left-click on printer applet

```
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  environment.systemPackages = with pkgs; [
    system-config-printer
  ];
```

### Expected behaviour

When right clicking on printer applet a "Printers" menu should appear. 

### Screenshots

This is what I'm expecting
![Image](https://github.com/user-attachments/assets/26f30899-e762-4107-a139-48a0444a47a1)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713549.035f8c0853c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@bobby285271 
@mkg20001 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380117
