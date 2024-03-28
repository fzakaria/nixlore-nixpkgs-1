From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE: "Mozc (Not available)" when switching input method with Ctrl+Space
Date: Thu, 28 Mar 2024 19:44:24 +0000
Message-ID: <299817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299817
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I searched the issue tracker for "mozc not available" and found no results, so here at least is something for a future person to find, even if it ends up being a duplicate.

I am trying to enable Japanese input method and I have never done it before so I'm learning for the first time how all this works. 

![image](https://github.com/NixOS/nixpkgs/assets/106511/f353c8a2-6466-4cfd-a8bb-4ea18b4839c0)

When I press Ctrl+Space to switch input method it says "Mozc (Not available)" rather than converting romaji to hiragana and kanji.

### Steps To Reproduce

Relevant bits of nix config:

```nix
  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  i18n.inputMethod.enabled = "fcitx5";
  i18n.inputMethod.ibus.engines = "mozc";

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
```

And in user packages I have:

```nix
      fcitx5-mozc
      fcitx5-gtk
```

Then use the GUI to add the input method:

![image](https://github.com/NixOS/nixpkgs/assets/106511/44456843-1cf4-42de-b5a7-7c76a87d1858)


### Expected behavior

[Something like this](https://youtu.be/wsSTyYfomxs?t=69)

In text form, it should convert typed romaji into hiragana, katakana, and kanji.

### Notify maintainers

@berberman @govanify @gebner @ericsagnes @pineapplehunter

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 23.11 (Tapir), 23.11.5541.56528ee42526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299817
