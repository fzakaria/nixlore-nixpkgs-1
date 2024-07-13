From: "sciyoshi" <sciyoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add shell completions
Date: Sat, 13 Jul 2024 00:37:02 +0000
Message-ID: <319894.c2226581368@nixpkgs.nixlore.dev>
In-Reply-To: <319894@nixpkgs.nixlore.dev>
References: <319894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319894#issuecomment-2226581368
X-GitHub-Login: sciyoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note that it happens when cross-compiling to aarch64, and if I don't have binfmt support then I get this error instead:

```
       > Running phase: installPhase
       > evaling implicit 'postInstall' string hook
       > /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/
bin/.tailscaled-wrapped: cannot execute binary file: Exec format error
       > /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/
bin/.tailscaled-wrapped: cannot execute binary file: Exec format error
       > /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/
bin/.tailscaled-wrapped: Success
       > /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/
bin/.tailscaled-wrapped: Success
       > /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/
bin/.tailscaled-wrapped: cannot execute binary file: Exec format error
       > /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/bin/tailscale: line 33: /nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/
bin/.tailscaled-wrapped: Success
       > installShellCompletion: error: installed shell completion file `/nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/share/bash-completion/completions/tailscale.bas
h' does not exist or has zero size
       > /nix/store/wnbrksan5znxv61w053kvq0n980yvhs2-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context
```
