From: "Marin-Kitagawa" <Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `archiver-3.5.1`: Insecure
Date: Mon, 20 Jan 2025 15:54:16 +0000
Message-ID: <375334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375334
X-GitHub-Login: Marin-Kitagawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I have a problem with a package called `archiver-3.5.1`. It is insecure and NixOS doesn't allow me to build. I don't have any such package in my `configuration.nix`. So, it seems to be dependency. I need to know which package depends on this.

```nix
error:
       … while calling the 'head' builtin
         at /nix/store/qj56cprlnvx9fqqsajb07yw6zc359jba-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/qj56cprlnvx9fqqsajb07yw6zc359jba-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/qj56cprlnvx9fqqsajb07yw6zc359jba-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/qj56cprlnvx9fqqsajb07yw6zc359jba-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/qj56cprlnvx9fqqsajb07yw6zc359jba-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/qj56cprlnvx9fqqsajb07yw6zc359jba-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘archiver-3.5.1’ in /nix/store/qj56cprlnvx9fqqsajb07yw6zc359jba-source/pkgs/by-name/ar/archiver/package.nix:31 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2024-0406
        - Package is unmaintained upstream

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘archiver-3.5.1’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "archiver-3.5.1"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘archiver-3.5.1’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "archiver-3.5.1"
              ];
            }
```

I know I can just follow the instructions at the end to allow this insecure package. But I don't want to do that. I just want to know which package is causing this so that I can remove it.

### Steps to reproduce

These are the only packages I have

```
age
appimage-run
appflowy
asdf-vm
autojump
bat
blueman
bluetooth_battery
bluez
bluez-experimental
bluez-tools
brave
btop
bun
catppuccin-kde
chezmoi
cmake
colloid-kde
dbeaver-bin
delta
dive
docker
docker-compose
dust
dutree
eza
fastfetch
fsearch
fzf
gh
git
git-credential-oauth
git-extras
gitFull
gitkraken
gitoxide
gnumake
gnupg
go
inputs.ghostty.packages.x86_64-linux.default
jq
kde-rounded-corners
kdePackages.dolphin-plugins
kdePackages.kdeconnect-kde
kdePackages.kiconthemes
kdePackages.ksvg
kdePackages.plasma-integration
kdePackages.qt6ct
kdePackages.qtstyleplugin-kvantum
kdePackages.sddm-kcm
keepassxc
libbtbb
libsForQt5.qt5ct
libsForQt5.qtstyleplugin-kvantum
lua
mesa
neovim
niv
nix-prefetch-github
nodePackages_latest.nodejs
nurl
nushell
obsidian
onefetch
onlyoffice-bin_latest
pavucontrol
peazip
pinentry-gtk2
pixi
podman
powershell
poetry
protobuf_28
python3
python312Packages.pip
qbittorrent
reversal-icon-theme
ripgrep
ripgrep-all
ruby_3_4
rustc
rustup
sherlock
solaar
sops
sqlite
stacer
steam-run
stilo-themes
sweet-nova
syncthing
themix-gui
tldr
tlp
tokyonight-gtk-theme
vk-bootstrap
vkbasalt
vkmark
vulkan-headers
vulkan-helper
vulkan-tools
vulkan-utility-libraries
vlc
wakatime
warp-terminal
whitesur-cursors
whitesur-gtk-theme
whitesur-icon-theme
wl-clipboard
xcp
yakuake
yarn-berry
yazi
yq
zed-editor
zellij
zig
zsh
```

### Expected behaviour

NixOS must build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250112.2fdec2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/ag09ln1ssy4yjbcz00x3i5zwq0g81k80-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/375334
