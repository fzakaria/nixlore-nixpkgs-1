From: "jstranik" <jstranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: quickfix
Date: Wed, 07 Aug 2024 21:46:20 +0000
Message-ID: <333096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333096
X-GitHub-Login: jstranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build quickfix

### Build log

```
error: builder for '/nix/store/3xcm94lp2b8n2smq9q008n9c5asz6r42-quickfix-1.15.1.drv' failed with exit code 127;
       last 10 log lines:
       > patching file configure.ac
       > patching file examples/Makefile.am
       > patching file src/Makefile.am
       > Running phase: configurePhase
       > evaling implicit 'preConfigure' string hook
       > + case `uname` in
       > ++ uname
       > + glibtoolize --copy
       > ./bootstrap: line 8: glibtoolize: command not found
       > /nix/store/agdfj08s6krggwyycdyrpasaivh68acv-stdenv-darwin/setup: line 203: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/3xcm94lp2b8n2smq9q008n9c5asz6r42-quickfix-1.15.1.drv'.
```

### Additional context

The package does not build on macos (darwin)

### Notify maintainers

@bhipple 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
- system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(janstranik): `"darwin, home-manager-21.11.tar.gz, nixpkgs"`
 - channels(root): `"nixpkgs-21.11pre336782.0a58eebd8ec, nixpkgs_unstable-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/Users/janstranik/.nix-defexpr/channels/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333096
