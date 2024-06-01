From: "skyl4b" <skyl4b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to add / run packages with pixi
Date: Sat, 01 Jun 2024 14:31:50 +0000
Message-ID: <316443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316443
X-GitHub-Login: skyl4b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've been trying out the [pixi package manager](https://github.com/prefix-dev/pixi) from [prefix.dev](https://prefix.dev/) on NixOS and I can't seem to use any packages installed with it. To the best of my knowledge, this is because it is based on the conda ecosystem, therefore requiring a FHS environment.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enter a Nix shell with the `pixi` package available
  ```sh
  nix shell nixpkgs#pixi
  ```
2. Create an empty directory for `pixi`
  ```sh
  mkdir pixi-test
  ```
3. Initialize the directory
  ```sh
  cd pixi-test && pixi init
  ```
4. Add the python package (for example)
  ```sh
  pixi add python
  ```
5. Error from NixOS cannot run unpatched binaries
  ```console
  [user@system:/tmp/pixi-test]$ pixi add python
  × Querying Python at `/tmp/pixi-test/.pixi/envs/default/bin/python3.12` failed with status exit status: 127 with exit status: 127
  │ --- stdout:
  │
  │ --- stderr:
  │ Could not start dynamically linked executable: /tmp/pixi-test/.pixi/envs/default/bin/python3.12
  │ NixOS cannot run dynamically linked executables intended for generic
  │ linux environments out of the box. For more information, see:
  │ https://nix.dev/permalink/stub-ld
  │ ---
  ```

### Expected behavior
The package is added properly and is available with `pixi shell`.

It seems to me that pixi requires a similar workflow as conda with nix, therefore expecting an FHS user environment created with a `pixi-shell` command (or similar, since it's a bit confusing). Inside this environment, it should be possible to add / execute packages.

### Additional context
I have a limited experience with Nix. If I am wrong about this, I would appreciate some suggestions / criticism.

### Notify maintainers
@aaronjheng
@edmundmiller

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240529.ad57eef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qgbn0imyridkb9527v6gnv6z3jzzprb9-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316443
