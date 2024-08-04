From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-gfm-alerts: init at 1.0.1
Date: Sun, 04 Aug 2024 01:35:49 +0000
Message-ID: <328747.c2267234840@nixpkgs.nixlore.dev>
In-Reply-To: <328747@nixpkgs.nixlore.dev>
References: <328747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328747#issuecomment-2267234840
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this in a dev shell:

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
              mdformat-gfm
              mdformat-gfm-alerts
              mdformat-tables
            ]))
          ];
        };
      }
    );
}
```

Yet, it doesn't seem to work; GFM alerts are still being escaped:

```
➜ mdformat --number README.md

➜ git diff | rg NOTE
-> [!NOTE]
+> \[!NOTE\]
```

Am I setting this up correctly? I'm admittedly not too familiar with how `withPlugins` works, but the plugin doesn't seem to get picked up like `mdformat-gfm` and `mdformat-tables`:

```
➜ mdformat --help | rg plugins
Installed plugins: mdformat_gfm: 0.3.6, mdformat_tables: 0.4.1
