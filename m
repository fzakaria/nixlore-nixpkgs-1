From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.tailscale
Date: Tue, 16 Jul 2024 00:55:08 +0000
Message-ID: <327515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327515
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
nix  build -L github:nixos/nixpkgs/nixos-unstable#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.tailscale
```
fails:
```
tailscale-aarch64-unknown-linux-gnu> Running phase: configurePhase
tailscale-aarch64-unknown-linux-gnu> calling 'preConfigure' function hook '_multioutConfig'
tailscale-aarch64-unknown-linux-gnu> Running phase: buildPhase
tailscale-aarch64-unknown-linux-gnu> Building subPackage ./cmd/tailscaled
tailscale-aarch64-unknown-linux-gnu> Running phase: installPhase
tailscale-aarch64-unknown-linux-gnu> evaling implicit 'postInstall' string hook
tailscale-aarch64-unknown-linux-gnu> /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/.tailscaled-wrapped: cannot execute binary file: Exec format error
tailscale-aarch64-unknown-linux-gnu> /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/.tailscaled-wrapped: Success
tailscale-aarch64-unknown-linux-gnu> /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/.tailscaled-wrapped: cannot execute binary file: Exec format error
tailscale-aarch64-unknown-linux-gnu> /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/.tailscaled-wrapped: cannot execute binary file: Exec format error
tailscale-aarch64-unknown-linux-gnu> /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/.tailscaled-wrapped: Success
tailscale-aarch64-unknown-linux-gnu> /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/.tailscaled-wrapped: Success
tailscale-aarch64-unknown-linux-gnu> installShellCompletion: error: installed shell completion file `/nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/share/bash-completion/completions/tailscale.bash' does not exist or has zero size
tailscale-aarch64-unknown-linux-gnu> /nix/store/wnbrksan5znxv61w053kvq0n980yvhs2-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context
```
see: https://github.com/NixOS/nixpkgs/pull/319894

cc: @peterablehmann @sciyoshi

### Additional context

n/a

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327515
