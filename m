From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pymupdf @ 1.24.10 on Darwin
Date: Sun, 20 Oct 2024 18:04:54 +0000
Message-ID: <350072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350072
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On Darwin, `nix-build -A python312Packages.pymupdf`
2. Observe: the checkimports step fails (pymupdf fitz)

This failure does not happen on Linux-x86_64.

### Build log

```sh
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pymupdf fitz
       > /nix/store/f0nb70gf98frbdpmc3vgdlqh6cp0k0a9-python-imports-check-hook.sh/nix-support/setup-hook: line 15: 25083 Killed: 9               /nix/store/ybnf7k6i9p244bbhsbxizqk65z58cwyr-python3-3.12.6/bin/python3.12 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
```

### Additional context

The failure happens for both `pymupdf` and `fitz` -- commenting each one out individually still triggered the error.

### Notify maintainers

@teto 
@emilazy for Darwin

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs````
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350072
