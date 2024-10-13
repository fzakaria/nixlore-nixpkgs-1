From: "skeggse" <skeggse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcc: wrong PYTHONPATH
Date: Sun, 13 Oct 2024 21:10:24 +0000
Message-ID: <348354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348354
X-GitHub-Login: skeggse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If I `nix-shell -p python3 bcc`, I cannot `import bcc` without manually tweaking the `PYTHONPATH`.

### Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-shell -p python3 bcc`
2. `python3 -c 'import bcc'`
3. ```
   Traceback (most recent call last):
     File "<string>", line 1 in <module>
   ModuleNotFoundError: No module named 'bcc'
   ```
### Expected behavior

No import error.

### Additional context

I can fix this by running:
```console
$ PYTHONPATH="$(cut -d: -f1 <<< "$PYTHONPATH")/$(cat "$(cut -d: -f1 <<< "$PYTHONPATH")/easy-install.pth"):$PYTHONPATH" python3 -c 'import bcc'
```
### Notify maintainers

@ragge
@Mic92
@thoughtpolice
@martinetd

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[skeggse@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.5518.ecbc1ca8ffd6
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348354
