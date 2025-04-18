From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Fri, 18 Apr 2025 07:33:41 +0000
Message-ID: <398815.rc2050264051@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2050244842@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2050244842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2050264051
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

Because this injecting configuration, maybe we can have `withConfig` function that would allow to generate the toml file that it expects and this function would also to pass in a plugins argument. The wrapper would than do `exec dprint --config ${config}`.
