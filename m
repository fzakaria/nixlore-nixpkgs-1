From: "juergjue" <juergjue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud-Client did not start: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Date: Thu, 26 Dec 2024 15:48:12 +0000
Message-ID: <368365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368365
X-GitHub-Login: juergjue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Hi,
I have a Problem and I hope you can help me, or it is a bug?
I'm trying to get NextCloud-Client Version 3.14.3 running on my Linux Mint 22, whilst it is working with default packpages it fails with Nix.

Other nix packages are working. Here the list of all packages I have already installed:
`nix-env -q`
flameshot-12.1.0-unstable-2024-12-03
freshfetch-0.2.0
neovim-0.10.2
nextcloud-client-3.14.3 <---------------the only one with a the locales problem
sublimetext-2.0.2
teamviewer-15.54.3
vscode-1.96.0

## Steps To Reproduce
Steps to reproduce the behavior:

1. Open Terminal and use: `nix-env -iA nixpkgs.nextcloud-client `or this: `nix-shell -p nextcloud-client`
2. Reboot and run nextcloud
3. This error occurs:

`nextcloud`
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.

process:20044): Gtk-WARNING **: 16:32:16.914: Locale not supported by C library.
	Using the fallback 'C' locale.
Gtk-Message: 16:32:16.914: Failed to load module "xapp-gtk3-module"
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(ResetNotification), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(ResetNotification), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
Aborted (core dumped)

## Expected behavior
To be able to use nextcloud on Linux Mint with nix-packagemanager

## Additional context

I have restored and played around with the locales of my system. This is the current output. Nothing what I have tried was successful:
`locale -a`
C
C.utf8
de_AT.utf8
en_AG
en_AG.utf8
en_AU.utf8
en_BW.utf8
en_CA.utf8
en_DK.utf8
en_GB.utf8
en_HK.utf8
en_IE.utf8
en_IL
en_IL.utf8
en_IN
en_IN.utf8
en_NG
en_NG.utf8
en_NZ.utf8
en_PH.utf8
en_SG.utf8
en_US.utf8
en_ZA.utf8
en_ZM
en_ZM.utf8
en_ZW.utf8
POSIX

My System is with an AMD Ryzen 5 PRO 7540U w/ Radeon 740M Graphics (12) @ 3.2GHz without any dedicated GPU. I have also installed mentioned module dependencies: xapp-gtk3-module with followed commands:
```
sudo apt install libxapp1
sudo apt install libgtk-3-0 libcanberra-gtk3-module
```
However the issue with the nextcloud nix package persists

## Metadata
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Linux Mint, 22 (Wilma), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368365
