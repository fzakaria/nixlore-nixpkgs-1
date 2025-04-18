From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Fri, 18 Apr 2025 07:30:08 +0000
Message-ID: <398815.rc2050253603@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2050244842@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2050244842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2050253603
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -45,5 +53,9 @@ let
>      name: _:
>      nameValuePair (removeSuffix ".nix" name) (import (./. + "/${name}") { inherit mkDprintPlugin; })
>    ) files;
> +  iterPlugins =
> +    plugins: map (p: "${builtins.toString p}/plugin.wasm") (builtins.filter isDerivation plugins);
> +  # cb arg: can pass a callback to filter out plugins from nixpkgs or a list of plugins
> +  withPlugins = cb: iterPlugins (if builtins.isFunction cb then cb plugins else cb);

This was made to satisfy the interface in https://github.com/numtide/treefmt-nix/pull/338 but maybe we should instead change the way treefmt-nix will consume dplugin. i.e. it could call (cfg.package.withPlugins cfg.plugins) internally to get a wrapper.
