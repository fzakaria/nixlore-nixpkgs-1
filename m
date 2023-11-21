From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clj-kondo attempting to access graalvm-ce
Date: Tue, 21 Nov 2023 19:34:46 +0000
Message-ID: <269029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269029
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Install clj-kondo and the following error occurs:
```
$ nix develop --impure
error: output '/nix/store/y6h6cq22izlr5dag6yz5wcaf0vai1l30-clj-kondo-2023.10.20' is not allowed to refer to the following paths:
         /nix/store/yzdpwaz10q8lrc6hhdqjyzw7970j5pdl-graalvm-ce-21.0.1
error: 1 dependencies of derivation '/nix/store/k8jfrm3ls00i8x58pwvwls80ibnh4r14-devenv-profile.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bzyb6xkp02qh2kgvp3y2l4n7cbwg851m-devenv-shell-env.drv' failed to build
```
No trouble installing clj-kondo a few weeks ago so could be a problem specific to the [latest release](https://github.com/NixOS/nixpkgs/pull/262474) if not my setup.

### Steps To Reproduce

`flake.nix`
``` nix
{
  description = "Example";

  inputs = {
    devenv.url =
      "github:cachix/devenv/9ba9e3b908a12ddc6c43f88c52f2bf3c1d1e82c1";

    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs = { self, flake-utils, nixpkgs, devenv }@inputs:
    flake-utils.lib.eachDefaultSystem (system:
      let
        overlays = [
          (self: super: rec {
            nodejs = super.nodejs-18_x;
            pnpm = super.nodePackages.pnpm;
          })
        ];
        pkgs = import nixpkgs { inherit overlays system; };
      in {
        devShells.default = devenv.lib.mkShell {
          inherit inputs pkgs;
          modules = [
            ({ pkgs, ... }: {
              packages = with pkgs; [
                babashka
                clj-kondo
                clojure
                clojure-lsp
                nodejs
                pnpm
              ];

              # ----------------------------------------------------------------
              # Postgres

              services.postgres.enable = true;

              services.postgres.extensions = extensions: [
                extensions.pgvector
                extensions.postgis
              ];

              services.postgres.initialDatabases =
                [ { name = "dev"; } { name = "test"; } ];

              # So we can connect over TCP rather than via a socket.
              services.postgres.listen_addresses = "127.0.0.1";

              # ----------------------------------------------------------------
              # Processes

              env.DATABASE_URL =
                "jdbc:postgresql://127.0.0.1:5432/dev?user=dev&password=please";

              # Apple have taken port 5000 for Control Center.
              env.OVERMIND_PORT = "3000";

              # Use Overmind to workaround Tailwind's esbuild internals.
              process.implementation = "overmind";

              processes = {
              };
            })
          ];
        };
      });
}
```
``` sh
nix develop --impure # because of devenv
```
### Expected behavior

clj-kondo should be installed.

### Notify maintainers

@r-ryantm @thiagokokada @bennyandresen @jlesquembre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[satoshi@miner01:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(jcf): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### See also

- [Slack thread in clojurians#clj-kondo](https://clojurians.slack.com/archives/CHY97NXE2/p1700663489243989)
- https://github.com/NixOS/nixpkgs/issues/95117

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269029
