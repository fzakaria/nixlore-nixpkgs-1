From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-circle-icon-theme: do not get libsForqt5 but breeze-icons
Date: Fri, 27 Oct 2023 18:47:22 +0000
Message-ID: <263769.c1783360044@nixpkgs.nixlore.dev>
In-Reply-To: <263769@nixpkgs.nixlore.dev>
References: <263769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263769#issuecomment-1783360044
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Top-level `breeze-icons` is an alias, I'm not sure if it should be used. And the inherit pattern is also discourage since it breaks our magic (splicing) for cross compilation.

The derivation still uses `libsForQt5.breeze-icons` and not the alias. It just asks for `breeze-icons` in the arguments, and gets it from `libsForQt5` in `all-packages.nix`.

```nix
  tela-circle-icon-theme = callPackage ../data/icons/tela-circle-icon-theme {
    inherit (gnome) adwaita-icon-theme;
    inherit (libsForQt5) breeze-icons;
  };

```
This way it is much easier to do an override if needed. As far as I known, it is better than passing full package sets as arguments to derivation functions.

Notice that `adwaita-icon-theme` from `gnome` is already passed in the same way.

This technique is used in several packages.
