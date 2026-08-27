From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: implementation of RFC 0146 meta.categories
Date: Thu, 27 Aug 2026 20:48:22 +0000
Message-ID: <360727.c5445041344@nixpkgs.nixlore.dev>
In-Reply-To: <360727@nixpkgs.nixlore.dev>
References: <360727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360727#issuecomment-5445041344
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] Add an empty list of categories to all existing packages' metadata.
Ideally by defaulting this field value, if possible, so that we only need
to modify a single place rather than every single package `meta`.
> - [ ]  Enforce "no custom categories" at build time. That is, every entry in
`meta.categories` must be in the concatenation of all `lib.categories.*.*`
values.

Those can be added to [`./pkgs/stdenv/generic/check-meta.nixcheck-meta.nix`](https://github.com/NixOS/nixpkgs/blob/5b6a3bfd9b2ac2e6144b422189e884284de3d1f0/pkgs/stdenv/generic/check-meta.nix#L362), and a list of enums of the categories should work for the type.
