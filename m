From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb: Module not found: six.moves
Date: Tue, 20 Aug 2024 00:07:17 +0000
Message-ID: <335945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335945
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using lldb via vscode to debug something. If I look at the console, I see
```
/nix/store/q9rcd0qbcs73pjj8zcpwpllzycc50zb4-lldb-14.0.6-lib/lib/python3.12/site-packages/lldb/__init__.py:16107: SyntaxWarning: invalid escape sequence '\*'
  """
Traceback (most recent call last):
  File "<input>", line 1, in <module>
ModuleNotFoundError: No module named 'six.moves'
```
### Steps To Reproduce
I don't have a reproducer :( I am somewhat hoping the fix is obvious to someone in-the-know.

### Expected behavior

No modules should be missing presumably.

### Notify maintainers
Maybe @RossComputerGuy ? Just based on https://github.com/NixOS/nixpkgs/pull/325175

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[shana@aya:~/programming/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.11 (Vicuna), 24.11.git.c9b8802fd130`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335945
