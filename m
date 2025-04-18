From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Fri, 18 Apr 2025 08:05:13 +0000
Message-ID: <398815.rc2050310897@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2050244842@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2050244842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2050310897
X-GitHub-Login: phanirithvij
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

initially I did create a wrapper out of `withPlugins` but @kachick pointed out in one of the review comments above that `dprint` and its wasm `plugins` can be out of sync in the nixpkgs branch, and that can cause incompatibile plugins to exist side by side dprint.
  - so we decided it is best to leave a wrapper out of this and just provide a method which returns a list of plugins, and this allows the dprint package to be not tied to the plugins, so the package can be easily customised.

I don't know if a `withConfig` is needed, as treefmt-nix already has a way to generate config and without treefmt-nix, the ideal solution would be a wrapper but that is not a good idea for dprint be with withPlugins or withConfig.

For now a simple fix would be renaming `withPlugins` to `iterPlugins` which returns a list of plugins, and it will be useful to non-treefmt-nix users as well.

edit: renamed withPlugins to iterPlugins
