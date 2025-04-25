From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Fri, 25 Apr 2025 07:12:49 +0000
Message-ID: <398815.rc2059688296@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2059661241@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2059661241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2059688296
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -45,5 +53,11 @@ let
>      name: _:
>      nameValuePair (removeSuffix ".nix" name) (import (./. + "/${name}") { inherit mkDprintPlugin; })
>    ) files;
> +  # cb arg: can pass a callback to filter out plugins from nixpkgs or a list of plugins

yeah, I was wrong. 

```nix
> dprint-plugins.getPluginList (plugins: [ plugins.dprint-plugin-toml (stdenv.mkDerivation {name="";}) ])
[
  "/nix/store/qxlz0j3d7dj16ffwrsww542nhnzqs1fa-dprint-plugin-toml-0.7.0/plugin.wasm"
  "/nix/store/269vjq5sxzng1y3j79zv6jsnpimhm3zw-unknown/plugin.wasm"
]
```
