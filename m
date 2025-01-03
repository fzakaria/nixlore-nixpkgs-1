From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Introduce an `allowBrokenPredicate`
Date: Fri, 03 Jan 2025 12:01:05 +0000
Message-ID: <370572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370572
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Similar to `allowUnfreePredicate`, there should be `allowBrokenPredicate`, to supply a list of packages that are marked as broken, but should not further influence evaluation success.

Example; Consider a Flake that has a `devShell`:

```nix
{ pkgs }:
pkgs.mkShell {
  packages = with pkgs; [
    # gVisor is marked as broken on aarch64-darwin
    gvisor
    # .. other packages
  ];
}
```

Now, running `nix flake check` will error on `aarch64-darwin`, as the `gVisor` package is marked as broken and `nix flake check` checking the `devShells` output.

There should be a way to supply exemptions to this, like `allowUnfreePredicate` does for non-free packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370572
