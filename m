From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 09:19:57 +0000
Message-ID: <331150.rc1698191795@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1697805832@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1697805832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698191795
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/update.bash b/pkgs/by-name/ne/nexusmods-app/update.bash
> @@ -7,3 +7,6 @@ set -o errexit -o nounset -o pipefail
>  package=nexusmods-app
>  nix-update "$package"
>  "$(nix-build --attr "$package".fetch-deps --no-out-link)"
> +
> +# Format using the nixfmt pinned in shell.nix
> +nix-shell --run "nixfmt pkgs/by-name/${package:0:2}/$package/**"

I think https://github.com/NixOS/nixpkgs/pull/326407 should catch anyone doing that since it enforces formatting for any files that were previously formatted.

But the PR you linked would make running nixfmt somewhat redundant, assuming there's no bugs in the implementation.

Still, I don't think it does any harm?
