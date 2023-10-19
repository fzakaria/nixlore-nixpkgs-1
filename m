From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/munin: fix two issues with extraAutoPlugins
Date: Thu, 19 Oct 2023 21:51:51 +0000
Message-ID: <261544.rc1366177038@nixpkgs.nixlore.dev>
In-Reply-To: <261544.patch.b78816eda2f1@nixpkgs.nixlore.dev>
References: <261544@nixpkgs.nixlore.dev> <261544.patch.b78816eda2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261544#discussion_r1366177038
X-GitHub-Login: bjornfor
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

Use $NIX_STORE (?) env var instead of hardcoding the path?
