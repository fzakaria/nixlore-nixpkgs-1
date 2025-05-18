From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ibus: `i18n.inputMethod.ibus.engines` doesn't provide specified input sources for GNOME
Date: Sun, 18 May 2025 13:18:05 +0000
Message-ID: <408382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408382
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

As GNOME has integrated the IBus input method framework, its settings are integrated into GNOME settings, and users can select the input methods they need with [GNOME Settings](https://gitlab.gnome.org/GNOME/gnome-control-center) (known as "Settings" in GNOME) under "Keyboards" -> "Input Sources" drop-down menu. By enabling the "Keyboards" -> "Show Extended Input Sources" with [GNOME Tweaks](https://gitlab.gnome.org/GNOME/gnome-tweaks), one should be able to see the available input methods under each languages.

However, this is not the case in the NixOS Unstable release. I specified `i18n.inputMethod.type = "ibus"` and added both `pkgs.ibus-engines.rime` and `pkgs.ibus-engines.libinput` to `i18n.inputMethod.ibus.engines`, but non of them appears in the "Input Source" as a Chinese input method. I also tried the `pkgs.ibus-engines.chewing` proposed in #407171, but it also doesn't work.

### Steps to reproduce

1. Set up a NixOS Unstable (25.05) environment with the following configuration included:

```nix
{ config, lib, pkgs, ... }:
{
  i18n.inputMethod = {
    type = "ibus";
    ibus = {
      engines = with pkgs.ibus-engines; [
        libinput
        rime
      ];
    };
  };

  services.xserver.enable = true;

  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  environment.systemPackages = with pkgs; [
    gnome-tweaks
  ];
}
```

2. Open GNOME Tweaks, navigate under the "Keyboards" tab, and check "Show Extended Input Sources".
3. Open GNOME Settings, navigate under the "Keyboards" tab and see the "Add Input Sources" drop-down menu.
4. Navigate to the "Add Input Settings" drop-down menu and select the "More" option (visualized as a vertical ellipses) below the English option, and see it become the "Other" option.
5. Select the "Other" option and see a list of languages, with input methods in the parentheses following each language.
6. See no options about Rime or libpinyin, but only a "Chinese" option.
7. Add the Chinese option as an input source, and find that it behaves just like a normal English QUARTY keyboard.

### Expected behaviour

See input sources "Chinese (Rime)" after adding "pkgs.ibus-engines.rime" inside the "Add Input Sources" menu.

### Screenshots

![Screenshot of GNOME Tweak, at the page "Keyboard", with the option "Show Extended Input Sources" checked](https://github.com/user-attachments/assets/b9ce844f-fd88-44d9-8863-fdc5c2d51010)

![Screenshot of GNOME Tweak, at the page "Keyboard", with the focus indicator at the "Add Input Sources" button](https://github.com/user-attachments/assets/414e04de-e3a3-469b-a9ff-86970be6a2d1)

![Screenshot of GNOME Tweak, at the page "Keyboard", with the focus indicator at the option "More" (the vertical ellipses)](https://github.com/user-attachments/assets/9fc355f3-3b4a-498d-86fc-6e39ad198823)

![Screenshot of GNOME Tweak, at the page "Keyboard", with the focus indicator at the option "Other"](https://github.com/user-attachments/assets/f8ba3c44-77d4-42b0-98f9-68b15344a6b4)

![Screenshot of GNOME Tweak, at the page "Keyboard", with the focus indicator at the option "Chinese", with no other Chinese-related options around it](https://github.com/user-attachments/assets/f3bf44d5-f4c2-4a1f-9d05-b009b20780e1)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source`

### Notify maintainers

@ericsagnes (author of the current `i18n.inputMethod` implementation)
@ttuegel (`ibus` package maintainer)
@linsui @ericsagnes (`ibus-engines.libpinyin` package maintainers)
@pmeiyu (`ibus-engines.rime` package maintainer)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408382
