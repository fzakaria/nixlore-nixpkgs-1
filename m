From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixpkgs-check-by-name` should have a test for multiple simultaneous failures
Date: Fri, 15 Dec 2023 02:15:51 +0000
Message-ID: <274345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274345
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixpkgs-check-by-name` tool that checks the [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) directory uses [various checks](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/nixpkgs-check-by-name/README.md#validity-checks).

A notable feature is that it can report multiple failures at once:
```
$ cd ~/src/nixpkgs
$ mkdir -p pkgs/by-name/fo/bar
$ $(nix-build -A tests.nixpkgs-check-by-name)/bin/nixpkgs-check-by-name .
pkgs/by-name/fo/bar: Incorrect directory location, should be pkgs/by-name/ba/bar instead.
pkgs/by-name/fo/bar: Missing required "package.nix" file.
Validation failed, see above errors
```

The tool currently only has tests for single errors. There should be a test to test multiple failures together, ideally as many of them as possible.

See [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test/nixpkgs-check-by-name#tests) for how tests can be declared.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274345
