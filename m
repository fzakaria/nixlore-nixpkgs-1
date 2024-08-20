From: "CryoMyst" <CryoMyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild` does not properly support subattributes
Date: Tue, 20 Aug 2024 15:12:00 +0000
Message-ID: <336082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336082
X-GitHub-Login: CryoMyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running `nixos-rebuild --flake .#group.system`, the command refers to `nix build .#nixosConfigurations."group.system".config.system.build.toplevel`, which does not follow the expected behavior of other Nix commands. Specifically, the command does not seem to treat the path as a typical attribute path, and it is unable to use subattributes like other Nix commands do.

### Steps To Reproduce

1. Run `nixos-rebuild --flake .#group.system`.
2. Observe that the command refers to `nix build .#nixosConfigurations."group.system".config.system.build.toplevel`.

### Expected behavior

The expected behavior is that `nixos-rebuild` should handle subattribute paths similarly to other Nix commands and not quote everything on the right hand side, allowing for proper grouping of machines and states under the same attribute.

### Additional context

I had two use cases for this:
1. General grouping of machines based on their purpose.
2. For my homelab, I modified the Terraform NixOS provider to have both a base and deployed state for bare metal machines. I wanted to group both states of that machine under the same attribute.

It seems like a possible oversight in the CLI, as it should allow for the usage of subattributes or nonstandard attribute paths.

### Notify maintainers

Not really sure who to ping here.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240725.5ad6a14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336082
