From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/tests: `misc.nix` is broken
Date: Tue, 17 Sep 2024 10:07:39 +0000
Message-ID: <342501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342501
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of the bug(s)

1. Introducing a test expected to fail, such as `{ expr = true; expected = false; }`, does not cause either way of running `lib`'s tests to fail:
   - `nix-instantiate --eval --strict lib/tests/misc.nix`
   - `nix-build lib/tests/release.nix`
2. Neither does introducing a “test” which throws directly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add the following to `lib/tests/misc.nix`, under `runTests { ... }`
```nix
    expectedFailure = { expr = false; expected = true; };
    throwingTest = throw "aaaaaanviugtonvgkjvncfkxj";
```
2. `nix-instantiate --eval --strict lib/tests/misc.nix`
3. `nix-build lib/tests/release.nix`

### Expected behavior

Both kinds of failures should be reported.

### Additional context

Those ways to run `lib`'s tests are documented in `lib/README.md`

### Notify maintainers

@NixOS/infra I guess?  Sorry if that isn't the right team, I couldn't find a library or testing one.

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.49, NixOS, 24.11 (Vicuna), 24.11pre-git`

 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/run/current-system/config/3rd-party/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342501
