From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: git-annex
Date: Fri, 12 Apr 2024 09:37:32 +0000
Message-ID: <303568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303568
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of git-annex fails on aarch64-darwin due to a failing test-case

### Steps To Reproduce

1. Build `git-annex` on aarch64-darwin

### Build log

```
Tests
  Repo Tests v10 locked
    Init Tests
      init:                                               OK (0.74s)
      add:                                                OK (1.66s)
    addurl:                                               FAIL (0.97s)
      ./Test/Framework.hs:86:
      addurl on file:///private/tmp/nix-build-git-annex-10.20240227.drv-0/git-annex-10.20240227-src/.t/49/tmprepo0/myurl failed with unexpected
 exit code (transcript follows)
      addurl file:///private/tmp/nix-build-git-annex-10.20240227.drv-0/git-annex-10.20240227-src/.t/49/tmprepo0/myurl 
      git-annex: security: createProcess: posix_spawnp: does not exist (No such file or directory)
      failed
      addurl: 1 failed
      
      Use -p '/addurl/' to rerun this test only.
    conflict resolution (mixed locked and unlocked file): OK (7.23s)
    version:                                              OK (0.60s)
    fix:                                                  OK (1.27s)
    unannex (no copy):                                    OK (0.69s)

1 out of 7 tests failed (13.14s)
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@peti 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/8zgn73r04imfsn9sjynvp0nkkwppxngf-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303568
