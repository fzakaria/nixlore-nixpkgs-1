From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: changing expired password over ssh fails with "passwd: No such file or directory"
Date: Thu, 09 May 2024 15:14:05 +0000
Message-ID: <310352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310352
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

When trying to change a expired password over ssh it fails with "passwd: No such file or directory"

### Steps To Reproduce
Steps to reproduce the behavior:
1. add user account and make it ssh loginable
2. expire account with `chage -d 0 username`
3. login over ssh
4.
```
You are required to change your password immediately (administrator enforced).
Last login: Thu Mar  7 15:30:51 2024 from 10.102.1.23
WARNING: Your password has expired.
You must change your password now and login again!
passwd: No such file or directory
```
### Expected behavior
A clear and concise description of what you expected to happen.

I would expect that it can find passwd and display a prompt for a new password

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

Maybe it is related to the hardcoded passwd path in pathnames.h of openssh? Because NixOS does not know about /usr/bin.
Symlinking the actual passwd binary from the nix store to /usr/bin/passwd works as an ugly workaround but is not the NixOS like solution.

### Notify maintainers

@dasJ

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310352
