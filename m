From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Coder `postInstall` fails because it doesn't have `completion` sub command
Date: Thu, 18 Jul 2024 01:30:10 +0000
Message-ID: <328067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328067
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this error today trying to activate a devShell

```
error: builder for '/nix/store/kmgpnp9ijccxm32x590yn4qlzk0crgzv-coder-2.11.4.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: installPhase
       > evaling implicit 'postInstall' string hook
       > Encountered an error running "coder", see "coder --help" for more information
       > error: unrecognized subcommand "completion fish"
       > Encountered an error running "coder", see "coder --help" for more information
       > error: unrecognized subcommand "completion zsh"
       > Encountered an error running "coder", see "coder --help" for more information
       > error: unrecognized subcommand "completion bash"
       > installShellCompletion: error: installed shell completion file `/nix/store/m2fw5g4mwq51fr6x0ygvzzkslxz5bwl8-coder-2.11.4/share/bash-completion/completions/coder.bash' does not exist or has zero size
       > /nix/store/nmlxdrr3wzxi9gqpp18fgj54cfa6dgw8-stdenv-darwin/setup: line 202: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/kmgpnp9ijccxm32x590yn4qlzk0crgzv-coder-2.11.4.drv'.
```

[I looked at the postInstall code and noticed this has been unchanged for years](https://github.com/NixOS/nixpkgs/blob/2e930eafb96fa1ed223c9665d96a44ff7529f386/pkgs/development/tools/coder/default.nix#L86-L89)

Yet `coder` apparently never had this subcommand(?) and only recently [are they even considering adding completion command](https://github.com/coder/coder/issues/13502).

I'm not sure why it was working before (and successfully built on my Linux desktop), but somehow this is breaking on M1 now.

[Another issue related to tailscale not building seems to have a similar problem](https://github.com/NixOS/nixpkgs/issues/327515) which is making me think *something changed* when handling errors on `postInstall` that was not being detected before.

### Notify maintainers
@ghuntley @kylecarbs @urandom

### Metadata
On the M1 System

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.6`
 - channels(cmp): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

On NixOS 24.05 system

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240630.7dca152`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/store/88ii9yk46c0acdrv14lgvpxn0a23afv8-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328067
