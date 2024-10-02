From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ofborg `passthru.tests` nixos tests with Darwin workaround should be reworked once underlying issue is fixed
Date: Wed, 02 Oct 2024 03:43:13 +0000
Message-ID: <345825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345825
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A growing number of PRs (see Additional Context below) are working around ofBorg CI failures when executing nixos tests on Darwin platforms. The underlying issue is tracked in https://github.com/NixOS/nixpkgs/issues/294725. Once that issue has been addressed, we can undo the workaround in these PRs (go back to simply referring to nixos tests unconditionally).

The tests fail with an error similar to:
```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/iz6wl6z51wgh2rpp245jgx002hcz55vg-Xresources-Xft.drv', but I am a 'x86_64-darwin' with features [...]
```

The workaround tends to look roughly like the following:
```nix
tests = lib.optionalAttrs stdenv.buildPlatform.isLinux {
      # Ref: https://github.com/NixOS/nixpkgs/issues/345825
      test = nixosTests.terminal-emulators.rio;
    };
```

### Expected behavior
Nixos tests should run (or at least gracefully skip themselves) on darwin architectures without explicitly avoiding them with `optionalAttrs`.

### Additional context
In addition to the originally linked PR ([344751](https://github.com/NixOS/nixpkgs/pull/344751)), where a [follow-up has been opened](https://github.com/NixOS/nixpkgs/pull/345722) to skip the test, I know of at least one other location ([Kitty](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/terminal-emulators/kitty/default.nix#L252)) where the problem has been worked around -- this was where I found my precedent to suggest the workaround myself. A quick grep of `rg 'tests = lib.optionalAttrs'` turned up another location ([zutty](https://github.com/nixos/nixpkgs/blob/master//pkgs/by-name/zu/zutty/package.nix#L49..L49)) so I suspect a fuzzier search may turn up a few others.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345825
