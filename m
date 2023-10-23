From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/munin: fix two issues with extraAutoPlugins
Date: Mon, 23 Oct 2023 12:19:39 +0000
Message-ID: <261544.rc1368570178@nixpkgs.nixlore.dev>
In-Reply-To: <261544.rc1366177038@nixpkgs.nixlore.dev>
References: <261544@nixpkgs.nixlore.dev> <261544.rc1366177038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261544#discussion_r1368570178
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -96,14 +96,22 @@ let
> [...]
>        mkdir -p "$out"
>        cd "$out"
>        ${lib.concatStringsSep "\n" (map intern-fn paths)}
>        chmod -R u+w .
> -      find . -type f -exec sed -E -i '
> -        s,(/usr)?/s?bin/,/run/current-system/sw/bin/,g
> +      ${pkgs.findutils}/bin/find . -type f -exec ${pkgs.gnused}/bin/sed -E -i '
> +        \%/nix/store/%! s,(/usr)?/s?bin/,/run/current-system/sw/bin/,g

This sent me down a bit of a rabbit hole, because it's `$NIX_STORE_PATH` when *invoking* nix (and not guaranteed to be set), but `$NIX_PATH` once the builder actually runs (and is guaranteed). Fixed, thanks.
