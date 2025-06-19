From: "Katzenbiber" <Katzenbiber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki-bin: xkbcommon error when using custom layout
Date: Thu, 19 Jun 2025 08:16:58 +0000
Message-ID: <418107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418107
X-GitHub-Login: Katzenbiber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to launch anki, it never opens and shows these error messages instead:

```log
xkbcommon: ERROR: [XKB-338] Couldn't find file "symbols/ultimatekeys" in include paths
xkbcommon: ERROR: [XKB-338] 1 include paths searched:
xkbcommon: ERROR: [XKB-338] 	/usr/share/X11/xkb
xkbcommon: ERROR: [XKB-769] Abandoning symbols file "(unnamed)"
xkbcommon: ERROR: Failed to compile xkb_symbols
xkbcommon: ERROR: [XKB-822] Failed to compile keymap
[2092575:2092720:0619/095801.474083:FATAL:xkb_keyboard_layout_engine.cc(651)] Keymap file failed to load: ultimatekeys
```

### Steps to reproduce

I assume it is sufficient to only have a custom layout defined and enabled like this:

```nix
    services.xserver.xkb.extraLayouts.ultimatekeys = {
      description = "The UltimateKEYS layout";
      languages = [
        "deu"
        "eng"
        "pol"
      ];
      symbolsFile = ./ultimatekeys;
    };
```

I don't know if it is relevant, but I also use fcitx5 in home-manager.
```nix
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = [ pkgs.fcitx5-mozc ];
  };
```

### Expected behaviour

Application should launch

### Screenshots

_No response_

### Relevant log output

```console
xkbcommon: ERROR: [XKB-338] Couldn't find file "symbols/ultimatekeys" in include paths
xkbcommon: ERROR: [XKB-338] 1 include paths searched:
xkbcommon: ERROR: [XKB-338] 	/usr/share/X11/xkb
xkbcommon: ERROR: [XKB-769] Abandoning symbols file "(unnamed)"
xkbcommon: ERROR: Failed to compile xkb_symbols
xkbcommon: ERROR: [XKB-822] Failed to compile keymap
[2092575:2092720:0619/095801.474083:FATAL:xkb_keyboard_layout_engine.cc(651)] Keymap file failed to load: ultimatekeys
```

### Additional context

I assume that the search path is not patched in the binary.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`

### Notify maintainers

@mahmoudk1000 @cything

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418107
