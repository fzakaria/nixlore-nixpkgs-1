From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swiProlog` with lsp in `extraPacks` no longer builds
Date: Wed, 21 Aug 2024 14:01:20 +0000
Message-ID: <336326.c2302132449@nixpkgs.nixlore.dev>
In-Reply-To: <336326@nixpkgs.nixlore.dev>
References: <336326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336326#issuecomment-2302132449
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems adding `git` to `buildInputs` allows it to build, it is not clear to me how `git` is being used here as I am not familiar with how packs work in swiProlog and why `9.2` made this necessary. From looking at that commit in `nixpkgs`, it appears to be something that changed upstream.

This builds:
```nix
(
  with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/8cdbfd38e917317cb07e760c8efaf2d0db04b705.tar.gz) {}); let
    prolog-language-server = fetchFromGitHub {
      owner = "jamesnvc";
      repo = "lsp_server";
      rev = "v2.2.11";
      hash = "sha256-6MYFulJsTTAKVtsFwLJy7Rn1d9ZlrD+EwpH93BA/GgQ=";
    };
  in
  swiProlog.override {
    extraPacks = [ "'file://${prolog-language-server}'" ];
  }
).overrideAttrs (final: prev: { buildInputs = prev.buildInputs ++ [ git ];})
```
