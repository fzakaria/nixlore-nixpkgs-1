From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos github-runner service - broken backwards compatibility with older pkgs.github-runner versions
Date: Sat, 03 Feb 2024 12:24:11 +0000
Message-ID: <286059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286059
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit at https://github.com/NixOS/nixpkgs/commit/388bfcef4a51efb55b2b447d2634d16ce486d32c added a new `nodeRuntimes` argument to the nixos github-runner service.

It passes this argument to the `pkgs.github-runner` (service.nix, line 25). However, this assumes that pkgs.github-runner has a `nodeRuntimes` argument, and older versions don't, therefore breaking backwards compatibility.

For example, you can't run this version of the service, with `github-runner` from "github:NixOS/nixpkgs/f9c5d92b43cc0c496f35f073386300e564e9939a", because that version of github-runner doesn't take the `nodeRuntimes` argument.

With Github Enterprise (on prem Github), the Github Runner version has to match the version of Github Enterprise, so this change breaks the ability to use the NixOS service. I think it's the case that because the `package` variable is defined in a let statement on line 25 of `service.nix`, I can't modify or override the behaviour as a consumer, so the service has to be modified.

### Possible solution

In https://github.com/NixOS/nixpkgs/pull/249103/files it looks like `nodeRuntimes` on the `github-runner` gets a default value anyway, so I think the correct behaviour would be for `nodeRuntimes` to only be passed to the override function of `pkgs.github-runner` if `nodeRuntimes` is set as a configuration option in the `github-runner` service.

### Steps To Reproduce

Overlay your `github-runner` package with an older version, e.g. github:NixOS/nixpkgs/f9c5d92b43cc0c496f35f073386300e564e9939a - these two files are enough to reproduce.

`flake.nix`:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-23.11";
    nixpkgs-ghrunner = {
      url = "github:NixOS/nixpkgs/f9c5d92b43cc0c496f35f073386300e564e9939a";
    };
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, nixos-generators, nixpkgs-ghrunner, ... }:
    let
      pkgsForSystem = system: import nixpkgs {
        inherit system;
        overlays = [
          (final: prev: { github-runner = nixpkgs-ghrunner.legacyPackages.${system}.github-runner; }) # Github runner for Github Enterprise version we have.
        ];
      };
      allHostnames = [
        "runner-1"
        "runner-2"
      ];
      forAllHostnames = f: nixpkgs.lib.genAttrs allHostnames (hostname: f {
        system = "x86_64-linux";
        pkgs = pkgsForSystem "x86_64-linux";
        hostname = hostname;
      });
    in
    {
      packages.vm = forAllHostnames ({ system, pkgs, hostname }: nixos-generators.nixosGenerate {
        system = system;
        specialArgs = {
          pkgs = pkgs;
          hostname = hostname;
          github-url = "https://github.com/a-h/self-hosted-runner-test";
        };
        modules = [
          # Pin nixpkgs to the flake input, so that the packages installed
          # come from the flake inputs.nixpkgs.url.
          ({ ... }: { nix.registry.nixpkgs.flake = nixpkgs; })
          # Apply the rest of the config.
          ./configuration.nix
        ];
        format = "qcow";
      });
    };
}
```

`configuration.nix`:

```nix
{ hostname, github-url, ... }: {
  networking = {
    hostName = hostname;
  };
  # Enable a Github Runner.
  services.github-runner = {
    enable = true;
    replace = true;
    url = github-url;
    tokenFile = "/run/secrets/github-runner/github_pat";
  };
  system.stateVersion = "23.11";
}
```

Try and build a VM image with `nix build ./#packages.vm.runner-1`

### Expected behavior

Expect `nixos.qcow2` file in the `result` directory.

### Additional context

```
error:
       … in the condition of the assert statement

         at /nix/store/rz50qm74nicyhql7wrsibvanlj5kdm78-source/lib/customisation.nix:249:17:

          248|     in commonAttrs // {
          249|       drvPath = assert condition; drv.drvPath;
             |                 ^
          250|       outPath = assert condition; drv.outPath;

       … while calling the 'seq' builtin

         at /nix/store/rz50qm74nicyhql7wrsibvanlj5kdm78-source/lib/customisation.nix:46:36:

           45|       newDrv = derivation (drv.drvAttrs // (f drv));
           46|     in lib.flip (extendDerivation (builtins.seq drv.drvPath true)) newDrv (
             |                                    ^
           47|       { meta = drv.meta or {};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'nodeRuntimes'

       at /nix/store/yh0dflhgdxcjxcqz7zsvnd9inizhkrj0-source/pkgs/development/tools/continuous-integration/github-runner/default.nix:1:1:
```

### Notify maintainers

@veehaitch @newam @thomasjm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286059
