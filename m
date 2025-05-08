From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperblobs: init at 2.8.0
Date: Thu, 08 May 2025 08:07:44 +0000
Message-ID: <404422.c2862153786@nixpkgs.nixlore.dev>
In-Reply-To: <404422@nixpkgs.nixlore.dev>
References: <404422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404422#issuecomment-2862153786
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't know why it was packaged?

This package is part of the [Hypercore protocol](https://docs.pears.com/) and was previously packaged for the [Hypermachines NLnet project](https://nlnet.nl/project/Hypermachines/). Now, it's [being migrated](https://github.com/ngi-nix/ngipkgs/issues/954) from the [NGIpkgs repo](https://github.com/ngi-nix/ngipkgs) to Nixpkgs with the goal of using it to package `Hypermachines` in the future.

> My opinion is that this is neither a package that can be used independently nor is it better than installing it with npm

From what I've read, [node_modules can still be useful by themselves](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#using-node_modules-directly-javascript-using-node_modules), so we can technically use this when composing `Hypermachines`.

Also, from what I've seen, having libraries packaged by themselves isn't that new or odd of a pattern in nixpkgs:
- [jellyfin-web](https://github.com/NixOS/nixpkgs/blob/4c925bf8450d1c460fb59e1ea592a9dd9815197b/pkgs/by-name/je/jellyfin-web/package.nix) -> [jellyfin-media-player](https://github.com/NixOS/nixpkgs/blob/4c925bf8450d1c460fb59e1ea592a9dd9815197b/pkgs/applications/video/jellyfin-media-player/default.nix)
- [polonium](https://github.com/NixOS/nixpkgs/blob/7bea7accd456e1bfe077d1016de9c7367fa5b7a0/pkgs/by-name/po/polonium/package.nix)
- [factoriolab](https://github.com/NixOS/nixpkgs/blob/7bea7accd456e1bfe077d1016de9c7367fa5b7a0/pkgs/by-name/fa/factoriolab/package.nix)
- [textlint-rule-terminology](https://github.com/NixOS/nixpkgs/blob/7bea7accd456e1bfe077d1016de9c7367fa5b7a0/pkgs/by-name/te/textlint-rule-terminology/package.nix)

That said, if it turns out that we don't really need this in the future, it wouldn't be a big deal to remove it as this likely won't break any user workflow, but for the meantime this package (as well as the other `Hypermachines` components) will be maintained and hopefully composed into a better shape.
