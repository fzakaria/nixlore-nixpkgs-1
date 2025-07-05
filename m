From: "SimmyD" <SimmyD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: barman: file errors
Date: Sat, 05 Jul 2025 07:33:33 +0000
Message-ID: <422635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422635
X-GitHub-Login: SimmyD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When running a few commands with barman i am getting :
```
[barman@TheDwyersServer:~/backups/db0/streaming]$ barman -d check-backup db0 20250705T154648    
DEBUG: The default backup strategy for postgres backup_method is: concurrent_backup
DEBUG: Checking backup 20250705T154648 of server db0
EXCEPTION: [Errno 2] No such file or directory: 'file'
See log file for more details.
```
and the logs show:
```
2025-07-05 16:57:02,089 [1095937] barman.cli ERROR: [Errno 2] No such file or directory: 'file'
See log file for more details.
Traceback (most recent call last):
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/cli.py", line 2563, in main
    args.func(args)
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/cli.py", line 1847, in check_backup
    server.check_backup(backup_info)
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/server.py", line 3783, in check_backup
    self.backup_manager.check_backup(backup_info)
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/backup.py", line 1782, in check_backup
    timelines = self.get_latest_archived_wals_info()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/backup.py", line 1550, in get_latest_archived_wals_info
    timelines[timeline] = self.get_wal_file_info(
                          ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/backup.py", line 1902, in get_wal_file_info
    return WalFileInfo.from_file(
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/infofile.py", line 407, in from_file
    kwargs["encryption"] = encryption_manager.identify_encryption(filename)
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/encryption.py", line 315, in identify_encryption
    if klass.recognize_encryption(filename):
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/57yhs41k4i215w9z0afw75zbqb687a7m-barman-3.14.1/lib/python3.12/site-packages/barman/encryption.py", line 213, in recognize_encryption
    process = subprocess.run(
              ^^^^^^^^^^^^^^^
  File "/nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/subprocess.py", line 548, in run
    with Popen(*popenargs, **kwargs) as process:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'file'
```
A lot of barman works but two commands so far throw this.

barman check-backup <server> <backupname>
barman diagnose

Any help would be amazing

### Steps to reproduce

Install barman

run barman diagnose

### Expected behaviour

no error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

[barman@TheDwyersServer:~/backups/db0/streaming]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.805766.7a732ed41ca0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/qa93f633xr6nxcx4075qwrn18n8bbl6k-nixos-25.05/nixos`

### Notify maintainers

@freezeboy
@Prince213
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422635
