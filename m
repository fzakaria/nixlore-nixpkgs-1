From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 07:38:42 +0000
Message-ID: <290715.c2094668103@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2094668103
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the above comments, and I think we can move forward with this PR in it's current form. It'd be nice to add documentation to `doc/languages-frameworks/javascript.section.md` about this function, with an example or two, and add a release-notes entry.

> this could be a near drop-in replacement for methods used in [geph](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/geph/default.nix?rgh-link-date=2024-02-22T22%3A47%3A46Z#L63), [kiwitalk](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ki/kiwitalk/package.nix?rgh-link-date=2024-02-22T22%3A47%3A46Z#L37), [pot](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/pot/default.nix?rgh-link-date=2024-02-22T22%3A47%3A46Z#L43), [vesktop](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ve/vesktop/package.nix?rgh-link-date=2024-02-22T22%3A47%3A46Z#L38), and [youtube-music](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/youtube-music/default.nix?rgh-link-date=2024-02-22T22%3A47%3A46Z#L32)
> 
> edit: can also be used in [gitbutler](https://github.com/NixOS/nixpkgs/pull/289664) and [modrinth-app](https://github.com/NixOS/nixpkgs/pull/289149)

It'd be nice to practice this new `fetchPnpmDeps` function on the packages mentioned here ^ - this would also give us confidence that the FODs it produces are solid enough. I personally would like to package [`bash-languague-server`](https://github.com/bash-lsp/bash-language-server) with such a `fetchPnpmDeps`, and it'd also be nice to see how is that packaged.

We could also wait a few weeks after you @Scrumplex have built these FODs, and I will try to build them as well afterwards with `nix build --rebuild $attr.pnpmDeps` to test the FOD hashes.
