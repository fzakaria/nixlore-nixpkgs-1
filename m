From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Sun, 18 Feb 2024 00:29:47 +0000
Message-ID: <289642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is an initial commit for [DeltaTouch](https://codeberg.org/lk108/deltatouch) Delta Chat client.
It is a [Delta Chat](https://delta.chat) client for Ubuntu Touch, [available at OpenStore](https://open-store.io/app/deltatouch.lotharketterer).  

## Things done

Built on x86_64-linux (Arch Linux with Nix installed via [Determinate Nix Installer](https://github.com/DeterminateSystems/nix-installer)).

Having correct icons requires installing qt5ct in the profile and selecting "suru" icon theme.
Tested by running:
```
$ nix profile install nixpkgs#qt5ct nixpkgs#lomiri.suru-icon-theme
$ export QT_QPA_PLATFORMTHEME=qt5ct
$ qt5ct # select Suru icon theme
$ nix run github:guibou/nixGL#nixGLIntel -- nix shell .#deltatouch
```

This is how it looks like:
![1](https://github.com/NixOS/nixpkgs/assets/18373967/0d81e063-0cab-44c5-ab33-60829d1043b5)
It is possible to configure account, send and receive messages. File selection dialog currently does not work outside of Lomiri desktop environment and I am not running the whole Lomiri, but it is usable anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/289642
base-commit: ca729afa8c24d9cfbecf752651faa76dc5824cfa
