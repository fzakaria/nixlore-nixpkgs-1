From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: init at 0.22.0
Date: Thu, 26 Jun 2025 00:55:28 +0000
Message-ID: <420068.c3006647110@nixpkgs.nixlore.dev>
In-Reply-To: <420068@nixpkgs.nixlore.dev>
References: <420068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420068#issuecomment-3006647110
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin error seems to be identical to https://github.com/NixOS/nixpkgs/issues/402677, which was _apparently_ fixed by https://github.com/NixOS/nixpkgs/pull/402872.

Maybe something about the build sandbox (and the grammar being a dependency) is causing `DYLD_LIBRARY_PATH` to not be set? If so, maybe it'd be fine when actually installed... I don't have a darwin machine to test this locally though.

Setting `DYLD_LIBRARY_PATH` in the builder to include the grammar on darwin causes the `--version` check to [pass](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15890140091), however I'm not sure if this is a fix or a workaround. Maybe this is hinting at an underlying issue with the python grammar bindings?

cc @stepbrobd

nixpkgs-review result

## `nixpkgs-review` result for [#420068](https://github.com/NixOS/nixpkgs/pull/420068)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420068`

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15890140091

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- keymap-drawer (python313Packages.keymap-drawer)
- keymap-drawer.dist (python313Packages.keymap-drawer.dist)
- python312Packages.keymap-drawer
- python312Packages.keymap-drawer.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- keymap-drawer (python313Packages.keymap-drawer)
- keymap-drawer.dist (python313Packages.keymap-drawer.dist)
- python312Packages.keymap-drawer
- python312Packages.keymap-drawer.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- keymap-drawer (python313Packages.keymap-drawer)
- keymap-drawer.dist (python313Packages.keymap-drawer.dist)
- python312Packages.keymap-drawer
- python312Packages.keymap-drawer.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- keymap-drawer (python313Packages.keymap-drawer)
- keymap-drawer.dist (python313Packages.keymap-drawer.dist)
- python312Packages.keymap-drawer
- python312Packages.keymap-drawer.dist
