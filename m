From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron: Inconsistent addition of `--enable-wayland-ime` when `NIXOS_OZONE_WL` is set
Date: Sat, 23 Nov 2024 09:58:47 +0000
Message-ID: <358368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358368
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I found that some packages add `--enable-wayland-ime` when `NIXOS_OZONE_WL` is set, and some do not.

- [10 Packages adding `--enable-wayland-ime`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20--enable-wayland-ime&type=code)
- [99 Packages using `NIXOS_OZONE_WL`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+NIXOS_OZONE_WL&type=code)

- I am using `fcitx5` and `KDE Plasma 6` and setting `NIXOS_OZONE_WL=1`
- `vesktop` allows Japanese input, while `VS Code` and `Slack` do not.
- If I add the `--enable-wayland-ime` flag and start `VS Code` or `Slack`, I can input Japanese.
- Therefore, I suggest adding this flag to all packages that use `NIXOS_OZONE_WL` if `NIXOS_OZONE_WL` is set.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Use Wayland and set `NIXOS_OZONE_WL=1`
2. Install Fcitx5 and mozc
3. Open vesktop and Slack

## Expected behavior

All packages allow Japanese input

## Screenshots

## Additional context

- About `NIXOS_OZONE_WL`: #291051
- This issue is also related to the problem that Electron does not provide the ability to override `--enable-wayland-ime` by setting an environment variable. (https://github.com/electron/electron/issues/33662#issuecomment-2211781618)
- According to Fcitx 5 wiki, it seems it is always recommended to add `--enable-wayland-ime` or `--gtk-version=4` (which is only supported in chromium/chrome) flag when launching Electron apps. (https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland#Chromium_.2F_Electron)
- It is possible to add flags using `~/.config/electron-flags.conf`, but "do not work for packages that bundle their own build of Electron" (https://wiki.archlinux.org/title/Wayland#Configuration_file).

## Metadata

## Notify maintainers

@mmahut @teutat3s
@eadwu @Synthetica9 @bobby285271 @Enzime

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358368
