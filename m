From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 09:54:05 +0000
Message-ID: <398815.rc2044142466@nixpkgs.nixlore.dev>
In-Reply-To: <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044142466
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -45,5 +47,22 @@ let
> [...]
> +    for auto update with nixpkgs-update to work
> +    we cannot have .wasm extension at the end in the name of the plugins
> +  */
> +  iterPlugins =
> +    plugins:
> +    map (p: "${builtins.toString p}/plugin.wasm@${p.src.outputHash}") (
> +      builtins.filter isDerivation plugins
> +    );

iterPlugins returns a list of plugin files (`/nix/store/.../plugin.wasm`) for the given plugins derivaitons.
