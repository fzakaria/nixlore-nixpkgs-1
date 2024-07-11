From: "sciyoshi" <sciyoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add shell completions
Date: Thu, 11 Jul 2024 17:45:39 +0000
Message-ID: <319894.c2223527291@nixpkgs.nixlore.dev>
In-Reply-To: <319894@nixpkgs.nixlore.dev>
References: <319894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319894#issuecomment-2223527291
X-GitHub-Login: sciyoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this issue when trying to build tailscale:
```
       > 2024/07/11 17:39:10 tailscaled does not take non-flag arguments: ["completion" "fish"]
       > 2024/07/11 17:39:10 tailscaled does not take non-flag arguments: ["completion" "zsh"]
       > 2024/07/11 17:39:10 tailscaled does not take non-flag arguments: ["completion" "bash"]
       > installShellCompletion: error: installed shell completion file `/nix/store/846nz10b9zjjvql2mqv341dvqm6ijrma-tailscale-aarch64-unknown-linux-gnu-1.68.2/share/bash-completion/completions/tailscale.bash' does not exist or has zero size
       > /nix/store/wnbrksan5znxv61w053kvq0n980yvhs2-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context
```
possibly due to the interaction with https://github.com/NixOS/nixpkgs/pull/306532. @peterablehmann were you not running into this?
