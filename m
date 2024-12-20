From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: albert
Date: Fri, 20 Dec 2024 09:49:24 +0000
Message-ID: <366759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366759
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

When I add `albert` to NixOS' `environment.systemPackages`, I get errors that appear to be related to my nix build environment being unable to resolve the host github.com to download the git submodules needed for `albert`

This is unlikely to be a problem only for albert and it's likely to be something about my setup, but I'm not sure where else to direct this error report.

## Build log

```
building '/nix/store/kmawa68b1amfc98nm9mwrml1yhsrx278-source.drv'...
exporting https://github.com/albertlauncher/albert.git (rev v0.26.6) into /nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source
Initialized empty Git repository in /nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/.git/
remote: Enumerating objects: 187, done.
remote: Counting objects: 100% (187/187), done.
remote: Compressing objects: 100% (179/179), done.
remote: Total 187 (delta 7), reused 109 (delta 3), pack-reused 0 (from 0)
Receiving objects: 100% (187/187), 208.68 KiB | 3.73 MiB/s, done.
Resolving deltas: 100% (7/7), done.
From https://github.com/albertlauncher/albert
 * tag               v0.26.6    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'i18n' (https://github.com/albertlauncher/i18n.git) registered for path 'i18n'
Submodule 'lib/QHotkey' (https://github.com/Skycoder42/QHotkey) registered for path 'lib/QHotkey'
Submodule 'lib/QNotification' (https://github.com/QtCommunity/QNotification) registered for path 'lib/QNotification'
Submodule 'plugins' (https://github.com/albertlauncher/plugins.git) registered for path 'plugins'
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/i18n'...
fatal: unable to access 'https://github.com/albertlauncher/i18n.git/': Could not resolve host: github.com
fatal: clone of 'https://github.com/albertlauncher/i18n.git' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/i18n' failed
Failed to clone 'i18n'. Retry scheduled
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QHotkey'...
fatal: unable to access 'https://github.com/Skycoder42/QHotkey/': Could not resolve host: github.com
fatal: clone of 'https://github.com/Skycoder42/QHotkey' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QHotkey' failed
Failed to clone 'lib/QHotkey'. Retry scheduled
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QNotification'...
fatal: unable to access 'https://github.com/QtCommunity/QNotification/': Could not resolve host: github.com
fatal: clone of 'https://github.com/QtCommunity/QNotification' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QNotification' failed
Failed to clone 'lib/QNotification'. Retry scheduled
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QNotification'...
fatal: unable to access 'https://github.com/QtCommunity/QNotification/': Could not resolve host: github.com
fatal: clone of 'https://github.com/QtCommunity/QNotification' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QNotification' failed
Failed to clone 'lib/QNotification' a second time, aborting
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/plugins'...
fatal: unable to access 'https://github.com/albertlauncher/plugins.git/': Could not resolve host: github.com
fatal: clone of 'https://github.com/albertlauncher/plugins.git' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/plugins' failed
Failed to clone 'plugins'. Retry scheduled
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/i18n'...
fatal: unable to access 'https://github.com/albertlauncher/i18n.git/': Could not resolve host: github.com
fatal: clone of 'https://github.com/albertlauncher/i18n.git' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/i18n' failed
Failed to clone 'i18n' a second time, aborting
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/plugins'...
fatal: unable to access 'https://github.com/albertlauncher/plugins.git/': Could not resolve host: github.com
fatal: clone of 'https://github.com/albertlauncher/plugins.git' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/plugins' failed
Failed to clone 'plugins' a second time, aborting
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QHotkey'...
fatal: unable to access 'https://github.com/Skycoder42/QHotkey/': Could not resolve host: github.com
fatal: clone of 'https://github.com/Skycoder42/QHotkey' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QHotkey' failed
Failed to clone 'lib/QHotkey' a second time, aborting
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/i18n'...
fatal: unable to access 'https://github.com/albertlauncher/i18n.git/': Could not resolve host: github.com
fatal: clone of 'https://github.com/albertlauncher/i18n.git' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/i18n' failed
Failed to clone 'i18n'. Retry scheduled
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QHotkey'...
fatal: unable to access 'https://github.com/Skycoder42/QHotkey/': Could not resolve host: github.com
fatal: clone of 'https://github.com/Skycoder42/QHotkey' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QHotkey' failed
Failed to clone 'lib/QHotkey'. Retry scheduled
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QNotification'...
fatal: unable to access 'https://github.com/QtCommunity/QNotification/': Could not resolve host: github.com
fatal: clone of 'https://github.com/QtCommunity/QNotification' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QNotification' failed
Failed to clone 'lib/QNotification'. Retry scheduled
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/plugins'...
fatal: unable to access 'https://github.com/albertlauncher/plugins.git/': Could not resolve host: github.com
fatal: clone of 'https://github.com/albertlauncher/plugins.git' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/plugins' failed
Failed to clone 'plugins'. Retry scheduled
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/plugins'...
fatal: unable to access 'https://github.com/albertlauncher/plugins.git/': Could not resolve host: github.com
fatal: clone of 'https://github.com/albertlauncher/plugins.git' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/plugins' failed
Failed to clone 'plugins' a second time, aborting
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/i18n'...
fatal: unable to access 'https://github.com/albertlauncher/i18n.git/': Could not resolve host: github.com
fatal: clone of 'https://github.com/albertlauncher/i18n.git' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/i18n' failed
Failed to clone 'i18n' a second time, aborting
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QHotkey'...
fatal: unable to access 'https://github.com/Skycoder42/QHotkey/': Could not resolve host: github.com
fatal: clone of 'https://github.com/Skycoder42/QHotkey' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QHotkey' failed
Failed to clone 'lib/QHotkey' a second time, aborting
Cloning into '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QNotification'...
fatal: unable to access 'https://github.com/QtCommunity/QNotification/': Could not resolve host: github.com
fatal: clone of 'https://github.com/QtCommunity/QNotification' into submodule path '/nix/store/lkdvsrgd41s6zxw1b1jv1h4kwmy44vif-source/lib/QNotification' failed
Failed to clone 'lib/QNotification' a second time, aborting

```

## Additional context

Resolving github.com works fine outside the context of the nix build (as evidenced by me posting this issue). It feels like a sandbox issue but I've toyed with disabling that to no effect.

This started happening in September when I updated my nixpkgs from https://github.com/NixOS/nixpkgs/archive/47b604b07d1e8146d5398b42d3306fdebd343986.tar.gz to https://github.com/NixOS/nixpkgs/archive/086b448a5d54fd117f4dc2dee55c9f0ff461bdc1.tar.gz.

## Metadata

```$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Notify maintainers

* @eljamm 
* @r-ryantm 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366759
