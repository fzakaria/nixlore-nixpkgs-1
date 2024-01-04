From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive broken fira font in lualatex (with fontsetup)
Date: Thu, 04 Jan 2024 15:33:27 +0000
Message-ID: <278718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278718
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I compile documents on nixos that use fira in lualatex with fontsetup the resulting documents have an unreadable font, see screenshot.


### Steps To Reproduce
Steps to reproduce the behavior:
1. install nixos
2. create a file `test.tex` with content
``` latex
\documentclass[]{article}
\usepackage[fira]{fontsetup}
\usepackage{lipsum}

\begin{document}
\lipsum
\end{document}
```
3. in the same directory as the file run `nix-shell -p texliveFull --run 'lualatex test.tex'
`

### Expected behavior
Have the correct (working) font.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/11725645/f9d4928a-b177-4611-afc7-630a8fcb564c)

### Additional context
according to the log it uses the otf file shipped with texlive not the system wide fira font files (making it even stranger that it is broken).

### Notify maintainers
@veprbl

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20240101.2d2ea8e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/rzphaas2lw2d5376k9f619580hcn4niq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278718
