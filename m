From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Tue, 13 Aug 2024 22:56:12 +0000
Message-ID: <295973.c2287325827@nixpkgs.nixlore.dev>
In-Reply-To: <295973@nixpkgs.nixlore.dev>
References: <295973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295973#issuecomment-2287325827
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds: in the [diff you cited](https://gist.github.com/pbsds/ccd24294cd6b77ea0c9f48d01b39abc5), are the following examples of "bad"?

```diff
-python311Packages.certbot-dns-ovh: ./pkgs/development/python-modules/certbot-dns-ovh/default.nix:37
-python311Packages.certbot-dns-rfc2136: ./pkgs/development/python-modules/certbot-dns-rfc2136/default.nix:35
-python311Packages.certbot-dns-route53: ./pkgs/development/python-modules/certbot-dns-route53/default.nix:35
+python311Packages.certbot-dns-ovh: ./pkgs/development/python-modules/certbot/default.nix:90
+python311Packages.certbot-dns-rfc2136: ./pkgs/development/python-modules/certbot/default.nix:90
+python311Packages.certbot-dns-route53: ./pkgs/development/python-modules/certbot/default.nix:90
```
```diff
-ocamlPackages.json-data-encoding-bson: ./pkgs/development/ocaml-modules/json-data-encoding/bson.nix:19
+ocamlPackages.json-data-encoding-bson: ./pkgs/development/ocaml-modules/json-data-encoding/default.nix:21
```
```diff
-steam-run: ./pkgs/games/steam/fhsenv.nix:344
-steam-run-native: ./pkgs/games/steam/fhsenv.nix:344
-steam-small: ./pkgs/games/steam/fhsenv.nix:313
+steam-run: ./pkgs/games/steam/steam.nix:43
+steam-run-native: ./pkgs/games/steam/steam.nix:43
+steam-small: ./pkgs/games/steam/steam.nix:43
``` 

And the following examples of "good"?

```diff
-vimPlugins.nvim-treesitter-parsers.yaml: ./pkgs/applications/editors/vim/plugins/vim-utils.nix:418
-vimPlugins.nvim-treesitter-parsers.yang: ./pkgs/applications/editors/vim/plugins/vim-utils.nix:418
-vimPlugins.nvim-treesitter-parsers.yuck: ./pkgs/applications/editors/vim/plugins/vim-utils.nix:418
-vimPlugins.nvim-treesitter-parsers.zathurarc: ./pkgs/applications/editors/vim/plugins/vim-utils.nix:418
-vimPlugins.nvim-treesitter-parsers.zig: ./pkgs/applications/editors/vim/plugins/vim-utils.nix:418
+vimPlugins.nvim-treesitter-parsers.yaml: ./pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix:3139
+vimPlugins.nvim-treesitter-parsers.yang: ./pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix:3150
+vimPlugins.nvim-treesitter-parsers.yuck: ./pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix:3161
+vimPlugins.nvim-treesitter-parsers.zathurarc: ./pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix:3172
+vimPlugins.nvim-treesitter-parsers.zig: ./pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix:3183
```

And the following an example of "meh"?

```diff
-xaos: ./pkgs/applications/graphics/xaos/default.nix:44
+xaos: ./pkgs/applications/graphics/xaos/default.nix:12
```
