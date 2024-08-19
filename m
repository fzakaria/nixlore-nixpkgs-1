From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Mon, 19 Aug 2024 15:20:53 +0000
Message-ID: <335342.rc1721965980@nixpkgs.nixlore.dev>
In-Reply-To: <335342.rc1721783114@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev> <335342.rc1721783114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#discussion_r1721965980
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -277,6 +278,12 @@ self = stdenv.mkDerivation {
>          fi
>          touch $out
>        '';
> +
> +      /** Intended to test `lib`, but also a good smoke test for Nix */
> +      nixpkgs-lib = import ../../../../lib/tests/test-with-nix.nix {

It's not really a package so RFC 140 "doesn't apply", but _something_ would be nice, I agree.
Currently this file documents that it's not entirely private. Something more formal or even machine-checkable would be nice, but I don't think we have a protocol for this yet.
Not an exact match, but maybe something in this direction?:
- https://github.com/NixOS/nixpkgs/issues/306506
