From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 11:07:32 +0000
Message-ID: <398815.rc2044272985@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2044258287@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2044258287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044272985
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
> @@ -57,8 +59,22 @@ rustPlatform.buildRustPackage rec {
>          DPRINT_CACHE_DIR="$(mktemp --directory)" dprint --version
>        '';
>      };
> -
>      updateScript = nix-update-script { };
> +
> +    withPlugins =

But what would be the solution? I linked a treefmt.nix config in the top post. that is how I am using the plugins.

`dprint.withPlugins` or `dprint --config <some config generated using dprint-plugins.withPlugins>` they both fall under this schema mismatch problem
