From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome: NAUTILUS_4_EXTENSION_DIR not set when core-utilities.enable = false;
Date: Thu, 30 Jan 2025 22:36:31 +0000
Message-ID: <378139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378139
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When [core-utilities.enable](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=gnome.core-utilities.enable) = `false`, then `NAUTILUS_4_EXTENSION_DIR` will not be set:

https://github.com/NixOS/nixpkgs/blob/7eed5cda8d45e1a0def0db553e6b76311f9961bf/nixos/modules/services/x11/desktop-managers/gnome.nix#L418

https://github.com/NixOS/nixpkgs/blob/7eed5cda8d45e1a0def0db553e6b76311f9961bf/nixos/modules/services/x11/desktop-managers/gnome.nix#L466-L468

This causes problems if users installs nautilus by themselves: [nautilus-python](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nautilus-python) extensions like [nautilus-open-in-blackbox](https://search.nixos.org/packages?channel=unstable&show=nautilus-open-in-blackbox&from=0&size=50&sort=relevance&type=packages&query=nautilus-open-in-blackbox) and [nautilus-open-any-terminal](https://search.nixos.org/packages?channel=unstable&show=nautilus-open-any-terminal&from=0&size=50&sort=relevance&type=packages&query=open-any-terminal) will not work properly.

In fact the [nautilus-open-any-terminal module](https://search.nixos.org/options?channel=unstable&show=programs.nautilus-open-any-terminal.enable&from=0&size=50&sort=relevance&type=packages&query=nautilus-open-any-terminal) sets it by itself if `gnome` is false.

https://github.com/NixOS/nixpkgs/blob/7eed5cda8d45e1a0def0db553e6b76311f9961bf/nixos/modules/programs/nautilus-open-any-terminal.nix#L31-L33

Setting it whenever gnome is `true` *and* nautilus is installed would be a good solution and compatible with the current behavior of `nautilus-open-any-terminal` setting the environment variable when gnome is `false`.
Another possible solution would be setting it whenever nautilus is installed and removing the respective part in `nautilus-open-any-terminal`.

### Steps to reproduce

Just set `services.xserver.gnome.core-utilities.enable = false;` and install any of the [nautilus-python](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nautilus-python) extensions (in this example I use `nautilus-open-in-blackbox` as it does not require any further configuration): 

```
# xserver.nix
{ config, pkgs, ... }:
{
  services = {
    xserver = {
      enable = true;
      desktopManager.gnome.enable = true;
      displayManager.gdm.enable = true;
    };
    gnome.core-utilities.enable = false;
  };

  environment = {
    systemPackages = with pkgs; [
      nautilus
      nautilus-open-in-blackbox
    ];
  };
}
```

Open nautilus, right click in/on a folder. There is no context menu entry "Open in BlackBox".

Adding:

```
environment = {
  sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${pkgs.nautilus-python}/lib/nautilus/extensions-4";
};
```

Solves the problem.

solves the problem.

### Expected behaviour

There should be a context menu entry "Open in BlackBox".

### Screenshots

Expected: 

![Image](https://github.com/user-attachments/assets/28f58a50-173c-4c85-ae62-7dcf0a8dec5f)

### Relevant log output

```console

```

### Additional context

I guess the whole discussion about the `NAUTILUS_4_EXTENSION_DIR` is also true for this part of `gnome.nix`

https://github.com/NixOS/nixpkgs/blob/7eed5cda8d45e1a0def0db553e6b76311f9961bf/nixos/modules/services/x11/desktop-managers/gnome.nix#L473-L475

However, I do not have to set this manually for [nautilus-python](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nautilus-python) packages to work. So I don't know if its superfluous. If someone could explain it would be great. I'm not that deep into the nix rabbithole (yet). 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05beta742084.9e4d5190a948`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@bobby285271 @jtojnar (did not tag hedning and dasj19 as tagging 4 people at once felt like spamming).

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378139
