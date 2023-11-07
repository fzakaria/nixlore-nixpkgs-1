From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skkDictionaries: split up skk-dicts
Date: Tue, 07 Nov 2023 21:09:29 +0000
Message-ID: <266144.rc1385588985@nixpkgs.nixlore.dev>
In-Reply-To: <266144.patch.7720f1a3f39e@nixpkgs.nixlore.dev>
References: <266144@nixpkgs.nixlore.dev> <266144.patch.7720f1a3f39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266144#discussion_r1385588985
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
> @@ -1,77 +1,192 @@
> -{ lib, stdenv, fetchurl, iconv, skktools }:
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +, nix-update-script
> +, nkf
> +, useUtf8 ? false

I made UTF-8 conversion of the dictionary files opt-in because it deviates from the vanilla experience. It might be beneficial to expose a top level `skkDictionariesUtf8` attribute if packages become to depend exclusively on UTF-8 dictionaries.
