From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.akregator: Internal Browser Renderer Is Blank/Corrupted
Date: Mon, 05 May 2025 04:55:19 +0000
Message-ID: <404277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404277
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue link: https://bugreports.qt.io/browse/QTBUG-135786

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In both Wayland and X11 sessions, my akregator internal browser panel fails to render anything correctly. This is all with KDE Plasma 6.

Oddly enough, the text boxes are selectable and clickable inside the viewer window (though I can't see any changes). But I can click around and go to external links from inside the corrupted viewer.

I've tried a number of potential solutions such as adding:
```nix
# configuration.nix

  environment.sessionVariables = {
    NIX_PROFILES = "${lib.concatStringsSep " " (lib.reverseList config.environment.profiles)}";
  };
```
As well as including a number of potentially related KDE packages that could provide some environment fix or missing dependencies:
```nix
  environment.systemPackages =
    with pkgs;
    [
      # Compression tooling
      _7zz
      zip
      unzip

      curl
      evtest-qt # For udev event testing
      fastfetch
      fd
      file
      fish
      htop
      hyfetch
      kotlin
      neovim
      nixos-rebuild-ng # Faster/safer nixos-rebuild
      opentabletdriver
      qt6Packages.qtstyleplugin-kvantum
      ripgrep
      samba # For Windows server set up
      tmux
      tree
      wget
      xdg-utils
      xp-pen-deco-01-v2-driver # Proprietary Artist 12 2nd Gen driver

      kdePackages.akregator # KDE RSS reader
      kdePackages.kcontacts
      kdePackages.kontact
      kdePackages.kontactinterface
      kdePackages.kiconthemes
      kdePackages.xdg-desktop-portal-kde
      kdePackages.qtwebengine
    ];
```
### Steps to reproduce

It reproduces just from running akregator. It reproduces even with only `nix shell nixpkgs#kdePackages.akregator`.

Running from terminal:
```shell
$ akregator
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
org.kde.pim.pimcommonactivities: Plasma activities is not running:  1
"https://crystalwobsite.gay/article_feed.atom"
"https://planet.kde.org/atom.xml"
"https://store.kde.org/content.rdf"
"https://planet.kde-espana.org/atom.xml"
kf.kio.core: mimetype() emitted again, or after sending first data!; job URL = QUrl("https://planet.kde.org/es")
kf.kio.core.connection: Socket not connected QLocalSocket::PeerClosedError
kf.kio.core: An error occurred during write. The worker terminates now.
<- runs but remains mostly silent ->
```
### Expected behaviour

The internal browser renders the article.

### Screenshots

X11 rendering:

![Image](https://github.com/user-attachments/assets/54eed49e-a33f-4134-b8f6-9dd6523970bd)

Wayland rendering:

![Image](https://github.com/user-attachments/assets/88d4da90-946e-443c-a03c-3f3e39420dba)

### Relevant log output

I'm doubtful the pipewire errors are related, as I get those even when just printing the version number:
```shell
$ akregator -v
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
akregator 6.4.0 (25.04.0)
QThreadStorage: entry 10 destroyed before end of thread 0x3897b250
QThreadStorage: entry 1 destroyed before end of thread 0x3897b250
QThreadStorage: entry 0 destroyed before end of thread 0x3897b250
```
### Additional context

I've looked into related bugs such as:

* #96255
* #190658

...though neither has helped me resolve the issue.

### System metadata
```shell
$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/crystal/.config/nix/nix.conf:/nix/store/ljwa4fcajnx78jm8rjcmqs6vzjq3f74h-plasma-workspace-6.3.4/etc/xdg/nix/nix.conf:/nix/store/2nk3cjv5c75qlicn3j12zpb21d9cm9jv-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/4ah76ri6vivpppv9nj3z3d6kl3187lp5-baloo-6.13.0/etc/xdg/nix/nix.conf:/home/crystal/.config/kdedefaults/nix/nix.conf:/nix/store/ljwa4fcajnx78jm8rjcmqs6vzjq3f74h-plasma-workspace-6.3.4/etc/xdg/nix/nix.conf:/nix/store/2nk3cjv5c75qlicn3j12zpb21d9cm9jv-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/4ah76ri6vivpppv9nj3z3d6kl3187lp5-baloo-6.13.0/etc/xdg/nix/nix.conf:/home/crystal/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/crystal/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/crystal/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/crystal/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jxs248g15qklggm9gfyddq822vkcrfg2-lix-2.91.1/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`
```
### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404277
