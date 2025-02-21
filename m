From: "benj9000" <benj9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <nix + flake newbie> `prettier` cannot find a plugin installed
Date: Fri, 21 Feb 2025 16:13:01 +0000
Message-ID: <341798.c2674966752@nixpkgs.nixlore.dev>
In-Reply-To: <341798@nixpkgs.nixlore.dev>
References: <341798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341798#issuecomment-2674966752
X-GitHub-Login: benj9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experience the same issue with a plugin I build with `pkgs.buildNpmPackage`.

From https://prettier.io/docs/plugins.html:
> Strings provided to plugins are ultimately passed to [import() expression](https://nodejs.org/api/esm.html#import-expressions), so you can provide a module/package name, a path, or anything else import() takes.

It feels like prettier does not look in the Nix store for plugins, because passing an absolute path to the plugin works for me either to the CLI or via the prettier configuration file, e.g., 
```sh
prettier --plugin=/nix/store/xyz-plugin-foo-in-the-nix-store/lib/node_modules/prettier-plugin-foo/lib/index.js example.ext
```

I am not an expert with Nix, and even less with NPM. I have played around with `pkgs.symlinkJoin` to merge both packages and hoped that it will make prettier find the plugin. Without success. Maybe there is some kind of option or environment variable to tell prettier where to look for plugins. There is the [prefix configuration](https://docs.npmjs.com/cli/v7/configuring-npm/folders#prefix-configuration), I do not know whether it can be utilized. And I saw, that there once was such thing which has been removed, compare https://prettier.io/blog/2023/07/05/3.0.0.html#plugin-search-feature-has-been-removed-14759-by-fisker.

My current compromise is wrapping the `prettier` command to reference the plugin. Unfortunately, this will only work as long as the plugin is **not** stated in any configuration like `.prettierrc.json`. 

This is my flake with a shell that provides Prettier bundled with [prettier-plugin-jinja-template](https://github.com/davidodenwald/prettier-plugin-jinja-template):
```nix
{
  description = "Prettier with plugins";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:

    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells = {
          default = pkgs.mkShell
            {
              name = "prettier-with-plugins";

              nativeBuildInputs =
                let
                  prettierPluginJinjaTemplate = pkgs.buildNpmPackage
                    rec {
                      pname = "prettier-plugin-jinja-template";
                      version = "v2.0.0";
                      src = pkgs.fetchFromGitHub {
                        owner = "davidodenwald";
                        repo = pname;
                        rev = version;
                        hash = "sha256-5xPR305Ux0SFhoBFJ3XdlOY2PqtAqZn1PQAy38HCJss=";
                      };
                      npmDepsHash = "sha256-dlQkvji36Za86lAt5ds8nphDnu2uA28tNZqZKzt2o5A=";
                      dontNpmPrune = true;
                    };

                  prettierWithPlugins = (pkgs.symlinkJoin {
                    name = "prettier-with-plugins";
                    paths = [
                      pkgs.nodePackages.prettier
                    ];
                    buildInputs = [ pkgs.makeWrapper ];
                    postBuild = ''
                      wrapProgram $out/bin/prettier \
                        --add-flags "--plugin=${prettierPluginJinjaTemplate}/lib/node_modules/prettier-plugin-jinja-template/lib/index.js"
                    '';
                  });
                in
                [
                  prettierWithPlugins
                ];
            };
        };
      }
    );
}
```
