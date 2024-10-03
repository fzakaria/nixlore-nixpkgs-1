From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auctex: remove
Date: Thu, 03 Oct 2024 05:50:55 +0000
Message-ID: <346026.rc1785663748@nixpkgs.nixlore.dev>
In-Reply-To: <346026.patch.3c5dfbe409f1@nixpkgs.nixlore.dev>
References: <346026@nixpkgs.nixlore.dev> <346026.patch.3c5dfbe409f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346026#discussion_r1785663748
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/auctex/default.nix b/pkgs/tools/typesetting/tex/auctex/default.nix
> @@ -1,41 +0,0 @@
> -{ lib, stdenv, fetchurl, emacs, texliveBasic, ghostscript }:
> -
> -let auctex = stdenv.mkDerivation ( rec {
> -  # Make this a valid tex(live-new) package;
> -  # the pkgs attribute is provided with a hack below.

Without this PR, users can build a tex environment containing auctex.  With this PR applied, presumably that can not be done easily.  Maybe we should update emacsPackages.auctex to make that easy.  Here is the doc: https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive-custom-packages
