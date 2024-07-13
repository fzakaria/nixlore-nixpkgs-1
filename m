From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell trying to execute /bin/bash in loop
Date: Sat, 13 Jul 2024 18:56:07 +0000
Message-ID: <326886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326886
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not sure why, but my user logs are full of this message:
```
jul 13 19:49:14 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:19 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:24 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:29 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:34 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:39 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:44 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:49 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:54 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:49:59 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:50:04 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:50:09 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:50:14 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:50:19 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
jul 13 19:50:24 yajothink .gnome-shell-wr[2976]: Falló al ejecutar el proceso hijo «/bin/bash» (No such file or directory)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Login on gnome

### Expected behavior
It shouldn't try to execute an unexisting binary.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The system + home manager flake is: `gitlab:yajoman/minfra/3b174a61a0d7a8a1a5d904a21ef21e3295815c09#yajothink`

### Notify maintainers

@bobby285271
@dasj19
@jtojnar
@hedning

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.20240707.1948467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/2nnisw4pxbifisbkg58hrnis9ycs5ah1-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326886
