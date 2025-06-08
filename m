From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New feature: datasette.withPlugins
Date: Sun, 08 Jun 2025 14:25:56 +0000
Message-ID: <415037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415037
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a wrapper to install datasette plugins that @Profpatsch commended I PR upstream. With #411459 though it may be worth using that pattern.

This is what I've been using.

```nix
final: prev:

let
  mkDatasettePlugin =
    { pluginName
    , rev
    , hash ? prev.lib.fakeHash
    , date ? "undefined"
    , version ? "unstable-${date}"
    , description ? null
    , owner ? "simonw"
    , extraDeps ? [ ]
    , poetry ? false
    , ...
    }@args:

    let
      f =
        { lib
        , python3Packages
        , fetchFromGitHub
        }:
        let

          pname = "datasette-${pluginName}";
          name = "${pname}-${version}";

          src = fetchFromGitHub {
            repo = pname;
            name = "${name}-source";
            inherit owner rev hash;
          };
        in
        python3Packages.buildPythonPackage ({
          inherit pname version src;
          meta = { inherit description pluginName; };
          propagatedBuildInputs = [
            python3Packages.datasette
          ] ++ extraDeps;
          doCheck = false;
          pyproject = true;
          build-system =
            if poetry then [
              python3Packages.poetry-core
            ] else [
              python3Packages.setuptools
            ];
        } // args);

    in
    prev.callPackage f { };

  mkPlugins =
    let
      mkPkg = f:
        let value = prev.callPackage f { inherit mkDatasettePlugin; };
        in { inherit value; name = value.meta.pluginName; };
    in
    files: builtins.listToAttrs (map mkPkg files);

in
{ inherit mkDatasettePlugin; } // mkPlugins [
  ./auth-github.nix
  ./cluster-map.nix
  ./copyable.nix
  ./dashboards.nix
  ./ics.nix
  ./json-html.nix
  ./leaflet.nix
  ./pretty-json.nix
  ./render-images.nix
  ./render-markdown.nix
  ./render-xlsx.nix
  ./ripgrep.nix
  ./vega.nix
  ./write.nix
]
```

The individual plugin files look like this — it's minimal.

```nix
{ mkDatasettePlugin
, python3Packages
}:
mkDatasettePlugin {
  pluginName = "copyable";
  date = "2022-03-25";
  description = "Datasette plugin for outputting tables in formats suitable for copy and paste";
  rev = "204d5c912a8d48c49155c67fba7339d4bb26ab9a";
  hash = "sha256-IYDVkE3RT6PaBXt2TrpnY0gI5iFwszelCIC1MmksTEM=";
  extraDeps = builtins.attrValues {
    inherit (python3Packages)
      tabulate
      ;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415037
