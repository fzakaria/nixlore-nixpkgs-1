From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coder `postInstall` fails because it doesn't have `completion` sub command
Date: Wed, 31 Jul 2024 21:41:39 +0000
Message-ID: <328067.c2261509868@nixpkgs.nixlore.dev>
In-Reply-To: <328067@nixpkgs.nixlore.dev>
References: <328067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328067#issuecomment-2261509868
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors in commands used to generate shell completions were silently ignored for ages, but https://github.com/NixOS/nixpkgs/pull/289517 introduced a sanity check. So this part was probably always happening
```
Encountered an error running "coder", see "coder --help" for more information
error: unrecognized subcommand "completion fish"
Encountered an error running "coder", see "coder --help" for more information
error: unrecognized subcommand "completion zsh"
Encountered an error running "coder", see "coder --help" for more information
error: unrecognized subcommand "completion bash"
```
but
```
installShellCompletion: error: installed shell completion file `/nix/store/bis68z1c920ph2fxz510kc01zyfkd931-coder-2.11.4/share/bash-completion/completions/coder.bash' does not exist or has zero size
```
is recent.
