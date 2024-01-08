From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When both `programs.bash.vteIntegration` and `programs.bash.undistractMe.enable` are true, shell prompt prints errors under sudo under wayland
Date: Mon, 08 Jan 2024 16:45:26 +0000
Message-ID: <279628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279628
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `prograns.bash.vteIntegration` and `programs.bash.undistractMe.enable` are true, under wayland, in a terminal, in sudo, an error message is printed (twice). It does not happen on tty. It does not happen when only one of these options is enabled

### Steps To Reproduce
Steps to reproduce the behavior:
1. open a terminal (i use foot)
2. `sudo -i`, enter password
3. press enter

### Expected behavior
A new prompt is shown, without errors.

### Screenshots
```
❯ sudo -i
[sudo] password for user: 
[root@host:~]# 
Authorization required, but no authorization protocol specified

/nix/store/7v1mkiwyhzwgba85pzcwlyjgskbvmqz5-xprop-1.2.6/bin/xprop:  unable to open display ':0'
Authorization required, but no authorization protocol specified

/nix/store/7v1mkiwyhzwgba85pzcwlyjgskbvmqz5-xprop-1.2.6/bin/xprop:  unable to open display ':0'

[root@host:~]# 
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
```console
❯ nix run 'nixpkgs#nix-info' -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05.20240102.bd645e8`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279628
