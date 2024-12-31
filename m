From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Tue, 31 Dec 2024 09:45:49 +0000
Message-ID: <369415.rc1900018872@nixpkgs.nixlore.dev>
In-Reply-To: <369415.rc1899618460@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.rc1899618460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1900018872
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -0,0 +1,41 @@
> [...]
> +        .decode("utf-8")
> +        .rstrip()
> +    )
> +    return sri
> +
> +
> +def update_plugins():
> +    data = requests.get("https://plugins.dprint.dev/info.json").json()["latest"]

Nice work, it's taking a good shape.

In terms of Nix style, I would push the common setup into a `mkDprintPlugin` constructor. What's good about a constructor is that it can be re-exposed to the user and provide them with more flexibility. This is useful for cases where they want to build their own plugins from different sources or versions.

You can also split each plugin into their own files and then use a combination of `builtins.readDir` to load each of the plugins separately. What's nice about this approach is that conflict merges are less likely to happen.

Putting all of this together, it would look a bit like this:

`default.nix`
```nix
{ lib, fetchurl }:
let
  mkDprintPlugin = { url, hash, pname, version, description, initConfig }:
    fetchurl {
      inherit hash url;
      name = "${pname}-${version}.wasm";
      meta.description = description;
      passthru.updateScript = ./update-plugins.py;
      passthru.initConfig = initConfig;
    };
  
  plugins = lib.mapAttrs (name: _: import name { inherit mkDprintPlugin }) (lib.filterAttrs (name: type: type == "regular" && name != "default.nix" && lib.hasSuffix ".nix" name) (builtins.readDir ./.));
in
plugins // { inherit mkDprintPlugin; }
```

And then each plugin file is:
```nix
{ mkDprintPlugin }:
mkDprintPlugin {
  pname = "g-plane-markup_fmt";
  version = "0.18.0";
  description = "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, and Vento formatter.";
  url = "https://plugins.dprint.dev/g-plane/markup_fmt-v0.18.0.wasm";
  hash = "sha256-G8UnJbc+oZ60V3oi8W2SS6H06zEYfY3wpmSUp+1GF8k=";
  updateUrl = "https://plugins.dprint.dev/g-plane/markup_fmt/latest.json";
  initConfig = {
    configExcludes = [ ];
    configKey = "markup";
    fileExtensions = [
      "html"
      "vue"
      "svelte"
      "astro"
      "jinja"
      "jinja2"
      "twig"
      "njk"
      "vto"
    ];
  };
}
```
