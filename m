From: "fynn-kropp" <fynn-kropp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing Plasma Browser Integration does not add its native messaging hosts to the ./mozilla/native-messaging-hosts directory
Date: Wed, 30 Oct 2024 01:32:38 +0000
Message-ID: <352248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352248
X-GitHub-Login: fynn-kropp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The wiki pages for [Firefox](https://wiki.nixos.org/wiki/Firefox#Tips) and [KDE Plasma](https://wiki.nixos.org/wiki/KDE) state that the steps required to install Firefox and enable the Plasma Browser Integration are to
1. Install KDE Plasma (either 5 or 6, this did not make a difference in testing) via the steps listed [here](https://wiki.nixos.org/wiki/KDE#Installation).
2. Install Firefox by adding `programs.firefox.enable = true` to either the system config or Home Manager.
3. Add the Firefox extension to the browser [here](https://addons.mozilla.org/en-US/firefox/addon/plasma-integration/).

Following these steps, the plugin reports "Failed to connect to the native host", the same way that can be seen in #281710. The fixes in that issue, as well as similar ones, did not resolve the issue. Neither did the instruction on the Firefox wiki page to add `programs.firefox.nativeMessagingHosts.packages = [ pkgs.plasma5Packages.plasma-browser-integration ];` since this is already included by default with the Plasma installation and causes the build to fail. Instead, the required fix was to manually copy the `org.kde.plasma.browser_integration.json` file from the Plasma Browser Integration package in `nix/store/{plasma-browser-integration-6.0.5}/lib/mozilla/native-messaging-hosts` to `{user}/.mozilla/native-messaging-hosts`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install KDE Plasma 5 or 6 per the wiki instructions.
2. Install Firefox per the wiki instructions.
3. Install the Firefox Plasma Browser Integration extension.
4. Get "Failed to connect to the native host" error since the `org.kde.plasma.browser_integration` application cannot be found (because there is no `org.kde.plasma.browser_integration.json` file in the relevant folder).
5. Copy the `org.kde.plasma.browser_integration.json` file from the package source into the `{user}/.mozilla/native-messaging-hosts` directory.
6. Plasma Browser Integration now works as expected.

### Expected behavior
It seems like `org.kde.plasma.browser_integration.json` should be moved to the above mentioned folder during the installation/build process, as appears to have been the case in the past.

### Additional context
The version of KDE Plasma (i.e. 5 or 6) and the way it was installed (system config or Home Manager) did not make a difference in testing. I have not tested any other Firefox extensions that require native hosts, so I can't say if there are more packages that are affected.

### Notify maintainers

#### Qt / KDE Team (as listed [here](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix#L859))
@ilya-fedin
@k900
@LunNova
@mjm
@nickcao
@SuperSandro2000
@ttuegel

### Metadata
``` bash
[floppy@nixos:~/.mozilla/native-messaging-hosts]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.6043.64b80bfb316b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352248
