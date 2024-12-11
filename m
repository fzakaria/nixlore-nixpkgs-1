From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Pycharm Community version mismatch
Date: Wed, 11 Dec 2024 13:22:32 +0000
Message-ID: <304755.c2535980346@nixpkgs.nixlore.dev>
In-Reply-To: <304755@nixpkgs.nixlore.dev>
References: <304755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304755#issuecomment-2535980346
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of the core issues here is that [`mkJetBrainsProduct`](https://github.com/NixOS/nixpkgs/blob/a73246e2eef4c6ed172979932bc80e1404ba2d56/pkgs/applications/editors/jetbrains/default.nix#L57-L78) blindly inherits the `version` from `bin/versions.json`.

This means we don't notice when the src-package is out of date; it _claims_ to be the same version as the bin-package.

`source/build.nix` [does actually set `version = buildVer`](https://github.com/NixOS/nixpkgs/blob/a73246e2eef4c6ed172979932bc80e1404ba2d56/pkgs/applications/editors/jetbrains/source/build.nix#L201-L204)[^1], but this is then overridden by `mkJetBrainsProduct`.

~~If no one beats me to it, I'll try and come up with a PR to fix this.~~ EDIT: done

[^1]: This still isn't perfect, since `buildVer` looks like `243.22562.145` instead of `2024.3.1`.
    I guess we'd want something like `version = "2024.3.1-243.22562.145"`?
