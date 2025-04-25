From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Fri, 25 Apr 2025 07:01:50 +0000
Message-ID: <398815.rc2059674311@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2059659441@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2059659441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2059674311
X-GitHub-Login: phanirithvij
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

>filtering isDervation

so I can use this

```nix
pkgs.dprint-plugins.getPluginList (builtins.attrValues pkgs.dprint-plugins)
```

while filtering out `getPluginList, mkDprintPlugin, override, overrideDerivation, recurseForDerivations`.

But I don' think it is needed anymore. will remove.
