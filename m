From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tensorflow collision
Date: Tue, 02 Jul 2024 07:43:23 +0000
Message-ID: <323965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323965
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```console
$ nix repl
Welcome to Nix 2.18.2. Type :? for help.

nix-repl> :l .                                                               
Added 21850 variables.

nix-repl> :b python3Packages.python.withPackages (p: [p.tensorflow p.torch])
```

### Build log

```
error: builder for '/nix/store/3h3mak3wv1nylnilm7skwzrh9651na84-python3-3.11.9-env.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/v06wfm1b8iijkm1pk6p5ick7xsvpx574-python3.11-tensorboard-2.16.2/bin/.tensorboard-wrapped' and `/nix/store/gaxcj0yb0vm41ykipgn25s8v53i1cq3m-python3.11-tensorboard-2.16.2/bin/.tensorboard-wrapped'
       For full logs, run 'nix log /nix/store/3h3mak3wv1nylnilm7skwzrh9651na84-python3-3.11.9-env.drv'.
```

### Additional context

The root cause is that tensorflow comes with its own dimension of python packages caused by these overrides here:

https://github.com/zimbatm/nixpkgs/blob/a128565b55085166b20cfbb0a6bcaa736d96630e/pkgs/top-level/python-packages.nix#L15045-L15090

So it's impossible to mix and match tensorflow and torch, or any other python package depending on tensorboard.

### Notify maintainers

@abbradar

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240529.c598bbf`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/home/zimbatm/go/src/github.com/NixOS/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323965
