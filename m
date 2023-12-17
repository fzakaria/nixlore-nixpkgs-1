From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pgvecto.rs
Date: Sun, 17 Dec 2023 16:28:20 +0000
Message-ID: <274509.c1859216703@nixpkgs.nixlore.dev>
In-Reply-To: <274509@nixpkgs.nixlore.dev>
References: <274509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274509#issuecomment-1859216703
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @alexmoras. Yes, I've got it working [in my config](https://github.com/anoadragon453/dotfiles/commit/de37bcd64f702b16115fb405f559e979a1e0260e#diff-8f732ff9aa6533343d2b0f42228f4091570a67c74472a2dce97786f89407d07d), and presumably @diogotcorreia has as well (whose dotfiles repo I linked to).

Typically to include a custom nix package in your config, you merge it into the upstream nixpkgs that your config is already pulling from by using [overlays](https://nixos.wiki/wiki/Overlays). I do this in my config - my [pkgs/default.nix](https://github.com/anoadragon453/dotfiles/blob/de37bcd64f702b16115fb405f559e979a1e0260e/pkgs/default.nix#L70-L128) file is just a big function with `self: super:` arguments (aka an overlay). I then [import that file](https://github.com/anoadragon453/dotfiles/blob/de37bcd64f702b16115fb405f559e979a1e0260e/flake.nix#L42-L58) (so `localpkgs` is now an overlay) and then pass that in the `overlays` list when instantiating nixpkgs. (`lib.mkPkgs` is [yet another custom function](https://github.com/anoadragon453/dotfiles/blob/de37bcd64f702b16115fb405f559e979a1e0260e/lib/default.nix#L68-L73)).

@diogotcorreia does things a bit differently. They have [a package definition](https://github.com/diogotcorreia/dotfiles/blob/7676201683a3785ef17eff9f4ad3295375c670bd/packages/pgvecto-rs.nix) which is a function with arguments `{ lib, stdenv, fetchurl, dpkg, postgresql }:`, which returns a derivation (created via [stdenv.mkDerivation](https://ryantm.github.io/nixpkgs/stdenv/stdenv)).

This then has [`callPackage` called on it, before wrapping it into an overlay](https://github.com/diogotcorreia/dotfiles/blob/7676201683a3785ef17eff9f4ad3295375c670bd/overlays/packages.nix#L9-L15) before that overlay is finally [used when creating a nixpkgs intstance](https://github.com/diogotcorreia/dotfiles/blob/7676201683a3785ef17eff9f4ad3295375c670bd/flake.nix#L86-L97).

So in short, you have a package derivation (either the output of `stdenv.mkDerivation` or `nixpkgs.callPackage` (or other functions)). You need to get it into an overlay function, then pass that overlay function when creating your instance of nixpkgs.

I appreciate this is not simple :) Ideally someone can PR this to nixpkgs to make this easier for everyone (though we should really get building it from source working first).

I learned myself by piecing together bits of other user's configs. If you want more fine-grained help, check out [the NixOS matrix chatroom](https://matrix.to/#/#nix:nixos.org).
