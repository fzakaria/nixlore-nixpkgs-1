From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crackmapexec: Fails to run with python 3.12 due to missing imp module
Date: Fri, 09 Aug 2024 20:28:59 +0000
Message-ID: <333529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333529
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
crackmapexec fails to run on the unstable branch.

Full backtrace :
```python
/nix/store/p599ivpsxjcg0rmipnf9xb8yx640vw18-crackmapexec-5.4.0/lib/python3.12/site-packages/cme/cli.py:35: SyntaxWarning: invalid escape sequence '\ '
  """,
Traceback (most recent call last):
  File "/nix/store/p599ivpsxjcg0rmipnf9xb8yx640vw18-crackmapexec-5.4.0/bin/.cme-wrapped", line 6, in <module>
    from cme.crackmapexec import main
  File "/nix/store/p599ivpsxjcg0rmipnf9xb8yx640vw18-crackmapexec-5.4.0/lib/python3.12/site-packages/cme/crackmapexec.py", line 10, in <module>
    from cme.cli import gen_cli_args
  File "/nix/store/p599ivpsxjcg0rmipnf9xb8yx640vw18-crackmapexec-5.4.0/lib/python3.12/site-packages/cme/cli.py", line 7, in <module>
    from cme.loaders.protocol_loader import protocol_loader
  File "/nix/store/p599ivpsxjcg0rmipnf9xb8yx640vw18-crackmapexec-5.4.0/lib/python3.12/site-packages/cme/loaders/protocol_loader.py", line 4, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. run `cme`

### Expected behavior
Should be marked as broken for python 3.12 and above due to not being maintained anymore, it should be recommended to use the maintained fork `netexec`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I may PR a proper fix later if I find time to do so

### Notify maintainers
@fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.11-amd64, Kali GNU/Linux, 2024.2, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"home-manager, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333529
