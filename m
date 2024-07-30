From: "ChecksumDev" <ChecksumDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coder `postInstall` fails because it doesn't have `completion` sub command
Date: Tue, 30 Jul 2024 20:02:13 +0000
Message-ID: <328067.c2259112715@nixpkgs.nixlore.dev>
In-Reply-To: <328067@nixpkgs.nixlore.dev>
References: <328067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328067#issuecomment-2259112715
X-GitHub-Login: ChecksumDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package seems fully bricked. I am reproducing this issue by attempting to install coder as a service on NixOS 24.11. 

nix-info:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.11 (Vicuna), 24.11pre658304.b73c2221a46c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

log:
```
Running phase: installPhase
evaling implicit 'postInstall' string hook
Encountered an error running "coder", see "coder --help" for more information
error: unrecognized subcommand "completion fish"
Encountered an error running "coder", see "coder --help" for more information
error: unrecognized subcommand "completion zsh"
Encountered an error running "coder", see "coder --help" for more information
error: unrecognized subcommand "completion bash"
installShellCompletion: error: installed shell completion file `/nix/store/bis68z1c920ph2fxz510kc01zyfkd931-coder-2.11.4/share/bash-completion/completions/coder.bash' does not exist or has zero size
/nix/store/z004gzhs1p6z755lrq4qzvzrp9b0r8xb-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/jbkgpl8cpmc3f6knza2gxj2c511hk1cy-coder-2.11.4.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/h0y4l6s36gzp32ms4n8wv50qzi3rbk24-unit-coder.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/86c76hds4ix0cirjl9aicl9yzbkl8mh3-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hmv60blrn1xl9k31jp9hp3bfmk8b2q5-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nsr21wlc6nmvpx9m67w7a7g1zv60zw90-nixos-system-cedar-24.11pre658304.b73c2221a46c.drv' failed to build
```
