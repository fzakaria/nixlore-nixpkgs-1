From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Mon, 17 Jun 2024 20:38:21 +0000
Message-ID: <311795.c2174381005@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#issuecomment-2174381005
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is some documentation about the bootstrap-tools process. https://github.com/NixOS/nixpkgs/tree/master/maintainers/scripts/bootstrap-files

if you put everything in a nar file you don't need static builds. darwin does this with `unpack.nar.gz` https://github.com/NixOS/nixpkgs/blob/96b134d49ff07e220bfe98d413f88be440b50188/pkgs/stdenv/darwin/make-bootstrap-tools.nix#L269 tho not sure why they use `dumpnar` rather than `nix-store --dump`.  the files in `unpack.nar.xz` contain rpaths relative to an `$ORIGIN` like anchor.
