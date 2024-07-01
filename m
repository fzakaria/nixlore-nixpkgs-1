From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow specifying specialArgs from nixos-rebuild?
Date: Mon, 01 Jul 2024 04:45:13 +0000
Message-ID: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`specialArgs` seems to be a feature of the NixOS module system where values can be specified and made available to all modules in the evaluated configuration.

These arguments appear to be useful in certain situations or approaches to structuring NixOS configurations where regular NixOS module options don't work as well (e.g. would cause infinite recursion), such as `imports = [ "base/${hostname}/partitions.nix" ]` or `lanIP = lanIPs.${hostname}`.

It is possible to specify `specialArgs` in Flake-based NixOS configurations, by specifying them in the expression invoking `nixpkgs.lib.nixosSystem`. However, there is no way to specify them when using `nixos-rebuild` with a non-Flake-based configuration.

I think a `--special-arg NAME VALUE` switch for `nixos-rebuild` would be a nice addition for these circumstances, and to make it possible to parametrize NixOS configurations in general.

Reference:
- https://stackoverflow.com/questions/47650857/nixos-module-imports-with-arguments

## Alternatives considered

- As mentioned, NixOS module options work well in most circumstances, though requiring constructs such as `mkIf` in some of them. However, it's not possible to specify them on the command line.
- Perhaps improving NixOS module options is possible, e.g. by using fixpoint evaluation to avoid the infinite recursion problem?
- It's possible to return modules from functions. However, this 1. [seems to be a legacy format which causes problems such as with error locations](https://stackoverflow.com/questions/47650857/nixos-module-imports-with-arguments#comment82676694_47654799), and 2. requires passing the arguments from the top-level downwards for each import, unlike module options and `specialArgs` which are available globally.
- An unversioned file containing any local data that would otherwise be passed as parameters, however, this prohibits building multiple configurations in one go.
- `builtins.getEnv` would be roughly equivalent to an unversioned file, with additional caveats.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323717
