From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: corretto19 has wrong `meta.position` (maybe related to usage of `overrideAttrs`?)
Date: Sun, 03 Dec 2023 18:00:11 +0000
Message-ID: <272142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272142
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of today, this search https://search.nixos.org/packages?channel=unstable&show=corretto19&from=0&size=50&sort=relevance&type=packages&query=corretto yields 3 items for Corretto.  The "Source"-buttons for ~~all~~some of them point to OpenJDK even though the package is Corretto.

Corretto has been added [recently](https://github.com/NixOS/nixpkgs/pull/263736) and is based on the corresponding OpenJDK version (using [overrideAttr](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/corretto/mk-corretto.nix#L25C5-L25C18)). At a first glance, the the usage of `overrideAttr` looks like the issue. However, when searching for [htop ](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=htop), the "Source"-button for `htop-vim` correctly points to `htop-vim.nix` eventhough the latter also uses `overrideAttr`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272142
