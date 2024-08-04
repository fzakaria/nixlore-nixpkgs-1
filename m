From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-gfm-alerts: init at 1.0.1
Date: Sun, 04 Aug 2024 14:24:14 +0000
Message-ID: <328747.c2267561932@nixpkgs.nixlore.dev>
In-Reply-To: <328747@nixpkgs.nixlore.dev>
References: <328747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328747#issuecomment-2267561932
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another weird observation...

inverting the order of the plugins in the `withPlugins` array (such that `mdformat-tables` comes before `mdformat-gfm-alerts` causes `mdformat_tables` to be loaded, but not `mdformat_gfm_alerts`:

```
➜ mdformat --help | rg plugins
Installed plugins: mdformat_tables: 0.4.1
```

#### `flake.nix`

```
{
  description = "mdformat-gfm-alerts test";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/1bca03dfe35b3a9a2b9442ba7c04d521abc9d055";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      flake-utils,
      nixpkgs,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShell = pkgs.mkShell {
          packages = with pkgs; [
            (mdformat.withPlugins (p: with p; [
              mdformat-tables
              mdformat-gfm-alerts
            ]))
          ];
        };
      }
    );
}
```

i just tested this again after adding a bunch of random plugins available in nixpkgs and only `mdformat_tables` was loaded.

might be related to how withPlugins works, i guess, or possibly how mdformat loads its plugins. in any case, i don't think it would make sense to block this PR because of this issue.
