From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: 26.1.2 -> 26.1.3
Date: Sat, 24 Feb 2024 21:16:03 +0000
Message-ID: <291193.rc1501698929@nixpkgs.nixlore.dev>
In-Reply-To: <291193.patch.78eaf072dbc1@nixpkgs.nixlore.dev>
References: <291193@nixpkgs.nixlore.dev> <291193.patch.78eaf072dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291193#discussion_r1501698929
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation rec {
>          owner = "itchio";
>          repo = pname;
>          rev = "v${version}-canary";
> -        sha256 = "sha256-veZiKs9qHge+gCEpJ119bAT56ssXJAH3HBcYkEHqBFg=";
> +        sha256 = "sha256-0AMyDZ5oI7/pSvudoEqXnMZJtpcKVlUSR6YVm+s4xv0=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
