From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: epkgs.treesit-grammars can't find native libraries anymore
Date: Fri, 01 Mar 2024 07:05:01 +0000
Message-ID: <292496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292496
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After a recent nixpkgs update my emacs can't find native tree-sitter libraries anymore: `Warning (treesit): Cannot activate tree-sitter, because language grammar for rust is unavailable (not-found): (libtree-sitter-rust libtree-sitter-rust.0 libtree-sitter-rust.0.0 libtree-sitter-rust.so libtree-sitter-rust.so.0 libtree-sitter-rust.so.0.0) No such file or directory`.

I still have `epkgs.treesit-grammars.with-all-grammars` in emacs deps and `emacs-packages-deps` has those libs in `/nix/store/m8v80bwvl8hs4pq1ayxfg6wrdfc3yjms-emacs-packages-deps/lib/` like it was before. But for some reason emacs doesn't look there anymore. It works if I add this path to `LD_LIBRARY_PATH`.

### Steps To Reproduce
Steps to reproduce the behavior:

Install emacs with `epkgs.treesit-grammars.with-all-grammars` ([here is](https://github.com/kurnevsky/nixfiles/blob/0e1e811e7679ccaf41fc2fd4d415b08948292631/modules/emacs/package.nix#L21) how I do it)

### Notify maintainers

@AndersonTorres @adisbladis @jwiegley @lovek323 @matthewbauer

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240228.9099616`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292496
