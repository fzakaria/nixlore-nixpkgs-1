From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 10:43:02 +0000
Message-ID: <331150.rc1698299165@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1697805832@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1697805832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698299165
X-GitHub-Login: corngood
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

Yeah, it's just unfortunate that running `fetch-deps` (e.g. via `maintainers/scripts/update-dotnet-lockfiles.nix`) will result in changes that fail tests.

There's no way to temporarily mark a file as 'generated' or otherwise cause it to be ignored by the format tests?

If not, it's not a big deal.  I think long-term we'll want to run `nixfmt` automatically in `fetch-deps` rather that depending on `nuget-to-nix` trying to hit what may be a moving target.
