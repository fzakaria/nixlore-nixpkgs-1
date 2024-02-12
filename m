From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netplan fails with: No such file or directory: '/usr/libexec/netplan/generate'
Date: Mon, 12 Feb 2024 10:55:04 +0000
Message-ID: <288267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288267
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`netplan generate` is failing with:  `No such file or directory: '/usr/libexec/netplan/generate' `

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p netplan`
2. `netplan generate`

Result:
```
$ netplan generate
Traceback (most recent call last):
  File "/nix/store/cz7zqr4pzjxcvsf4bvfd9lbi622flhp8-netplan-0.106.1/bin/netplan", line 23, in <module>
    netplan.main()
  File "/nix/store/cz7zqr4pzjxcvsf4bvfd9lbi622flhp8-netplan-0.106.1/share/netplan/netplan/cli/core.py", line 56, in main
    self.run_command()
  File "/nix/store/cz7zqr4pzjxcvsf4bvfd9lbi622flhp8-netplan-0.106.1/share/netplan/netplan/cli/utils.py", line 243, in run_command
    self.func()
  File "/nix/store/cz7zqr4pzjxcvsf4bvfd9lbi622flhp8-netplan-0.106.1/share/netplan/netplan/cli/commands/generate.py", line 46, in run
    self.run_command()
  File "/nix/store/cz7zqr4pzjxcvsf4bvfd9lbi622flhp8-netplan-0.106.1/share/netplan/netplan/cli/utils.py", line 243, in run_command
    self.func()
  File "/nix/store/cz7zqr4pzjxcvsf4bvfd9lbi622flhp8-netplan-0.106.1/share/netplan/netplan/cli/commands/generate.py", line 85, in command_generate
    sys.exit(subprocess.call(argv))
             ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python3-3.11.7/lib/python3.11/subprocess.py", line 389, in call
    with Popen(*popenargs, **kwargs) as p:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python3-3.11.7/lib/python3.11/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python3-3.11.7/lib/python3.11/subprocess.py", line 1950, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/usr/libexec/netplan/generate'
```
### Expected behavior
It should work.

### Screenshots
N/A

### Additional context
I need to use netplan locally to test generated configs, I don't actually need to apply them locally.

### Notify maintainers

@mkg20001

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/f6nqbqmia2x0lcdzjblcgn751kasnjhw-nix-info
copying path '/nix/store/f6nqbqmia2x0lcdzjblcgn751kasnjhw-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.14, NixOS, 23.11 (Tapir), 23.11.20240127.56911ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/gsydlhd8sya1wf5prv1p8sg4dd91gna4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288267
