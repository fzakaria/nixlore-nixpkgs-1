From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.mkDerivation: patches with renames fail to apply
Date: Wed, 08 Jan 2025 09:40:21 +0000
Message-ID: <370363.c2577221995@nixpkgs.nixlore.dev>
In-Reply-To: <370363@nixpkgs.nixlore.dev>
References: <370363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370363#issuecomment-2577221995
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have used `fetchurl` and not `fetchpatch2` for the last patch. (only the last patch above has renames)

so it should not use lsdiff or filterdiff. (stdenv.mkDerivation uses the `patch -p1` command. `pkgs/stdenv/generic/setup.sh`)

And I checked with `patch -p1` and it is failing. So `git apply` is the only correct way to use it.

from the above pr you linked
> fixes found in the wild:
>
>    https://github.com/anduril/jetpack-nixos/commit/8bf417eb6c8ebe61de31d1c1049dd8bd03856dec

that seems like a solution

```console
# in current master first pr/patch is already merged
$ curl -L https://github.com/NixOS/nixpkgs/pull/370188.diff | patch -p1
...
$ curl -L https://github.com/kachick/nixpkgs/pull/3.diff | patch -p1
patching file pkgs/by-name/dp/dprint/plugins/default.nix
Hunk #1 FAILED at 15.
Hunk #2 FAILED at 32.
2 out of 2 hunks FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/default.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
Hunk #1 FAILED at 15.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
Hunk #1 FAILED at 8.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
Hunk #1 FAILED at 8.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
Hunk #1 FAILED at 8.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
Hunk #1 FAILED at 8.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
Hunk #1 FAILED at 11.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
Hunk #1 FAILED at 8.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
Hunk #1 FAILED at 15.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
Hunk #1 FAILED at 13.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
Hunk #1 FAILED at 18.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
Hunk #1 FAILED at 11.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix.rej
patching file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
Hunk #1 FAILED at 11.
1 out of 1 hunk FAILED -- saving rejects to file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix.rej
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
patching file pkgs/by-name/dp/dprint/plugins/update-plugins.py 
```
