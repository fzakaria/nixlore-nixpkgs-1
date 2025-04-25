From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Fri, 25 Apr 2025 06:49:37 +0000
Message-ID: <398815.rc2059659441@nixpkgs.nixlore.dev>
In-Reply-To: <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2059659441
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -45,5 +53,11 @@ let
> [...]
>      nameValuePair (removeSuffix ".nix" name) (import (./. + "/${name}") { inherit mkDprintPlugin; })
>    ) files;
> +  # cb arg: can pass a callback to filter out plugins from nixpkgs or a list of plugins
> +  getPluginList =
> +    cb:
> +    map (p: "${builtins.toString p}/plugin.wasm") (
> +      builtins.filter isDerivation (if builtins.isFunction cb then cb plugins else cb)
> +    );

Not a strong preference but, usually I would avoid polymorphic function arguments. From a userperspective this is not much harder to use and documentation gets actually shorter, because we don't need to special case:

```suggestion
  getPluginList =
    cb:
    map (p: "${builtins.toString p}/plugin.wasm") (
      builtins.filter isDerivation (cb plugins)
    );
```
