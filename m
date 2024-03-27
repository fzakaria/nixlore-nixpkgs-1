From: "Rusted-Silver" <Rusted-Silver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: GNS3, problem with python
Date: Wed, 27 Mar 2024 09:13:04 +0000
Message-ID: <299447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299447
X-GitHub-Login: Rusted-Silver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
users.users.myuser = {
        packages = with pkgs; [ 
        gns3-gui 
        ];
};
environment.systemPackages = with pkgs; [
        gns3-server
];
```
### Build log
```
error: builder for '/nix/store/86jsc2db9z9gaw6myvdz7cz7am8ak993-gns3-server-2.2.46.drv' failed with exit code 1;
       last 10 log lines:
       >   /nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8/lib/python3.11/pathlib.py:871: RuntimeWarning: coroutine 'AsyncioBytesIO.close' was never awaited
       >     self = cls._from_parts(args)
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/compute/qemu/test_qemu_manager.py::test_create_image_with_not_supported_characters_by_filesystem - UnicodeEncodeError: 'error' codec can't encode characters in position 1-1: ...
       > = 1 failed, 901 passed, 1 skipped, 1 deselected, 449 warnings, 3 rerun in 126.80s (0:02:06) =
       > /nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/86jsc2db9z9gaw6myvdz7cz7am8ak993-gns3-server-2.2.46.drv'.
error: 1 dependencies of derivation '/nix/store/d92qqfwmprjws5nlx7rlxfgbd8hwqgqx-gns3-server-2.2.46_fish-completions.drv' failed to build
```
### Additional context
after switching between commits in nixpkgs, this commit is what caused the problem
https://github.com/NixOS/nixpkgs/commit/b3bced21a8acebb9e8777c5af8de851c49d8637e
my temporary fix for now is reverting back a commit, to 093051473fd84cce950f574e77754353a5731463

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240321.0930514`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/rplv9glv7gy3a10kwqdkhmfsfjp63wmy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299447
