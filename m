From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby-modules: runtests.sh and other test infra doesn't work
Date: Tue, 09 Jul 2024 03:35:09 +0000
Message-ID: <325719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325719
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I recently encountered a regression in `rubyPackages.solargraph` on the `release-24.05` branch, where the executable fails to start with a gem dependency issue. It's fixed now in `master`, but I'm interested in adding a smoke test to make sure it doesn't happen again. Just running the executable and ensuring the exit code is 0 would be sufficient. I imagine the same could be done for other executable gems.

I started looking into the tests in the `pkgs/development/ruby-modules` dir. I first tried running `runtests.sh`, but this crashes with the error below.

I also tried running an individual test with `cd with-packages; nix-build test.nix`. This looked more promising for building all the gems, but also failed (with 72 dependencies failed to build).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd <nixpkgs>/pkgs/development/ruby-modules/`
2. `./runtests.sh`

Output: https://gist.github.com/thomasjm/53c9211714f9c034c8f52a9f7257cb43

### Expected behavior
The Ruby test infrastructure should run and tests should pass, so we can use and extend it to ensure Ruby packages work. I think it would be good if it ran routinely, perhaps as a NixOS test?

### Notify maintainers

@marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/home/tom/tools/nixpkgs_other`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325719
