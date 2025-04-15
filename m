From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 11:14:43 +0000
Message-ID: <398815.rc2044284705@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2044258287@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2044258287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044284705
X-GitHub-Login: kachick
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

Sorry if I’m missing something about treefmt.nix - I haven’t used it much yet.

Regarding:

>`dprint --config <some config generated using dprint-plugins.withPlugins>`

Using this approach, it seems easier to mix different channels for dprint itself and its plugins directly in Nix code.

If we were to achieve the same result with `dprint.withPlugins`, it looks like we’d need to define an overlay. Is that understanding correct?
