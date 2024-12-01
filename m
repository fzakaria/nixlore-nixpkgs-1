From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ShellCheck `environment.*shell*` options to avoid use of Bashisms (and for QA)
Date: Sun, 01 Dec 2024 01:41:05 +0000
Message-ID: <360637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360637
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Code in the `environment.shellInit` family of options, including `environment.shellInit`, `loginShellInit`, and `interactiveShellInit`, should not be assumed to be Bash.

Shellcheck can [check for POSIX portability](https://github.com/koalaman/shellcheck#portability). It is a good choice because [it is already in use in other parts of NixOS](https://github.com/NixOS/nixpkgs/blob/ac35b104800bff9028425fec3b6e8a41de2bbfff/nixos/doc/manual/release-notes/rl-2411.section.md?plain=1#L79-L86). If there are doubts about using it, an alternative could be [checkbashisms](https://sourceforge.net/projects/checkbaskisms/) (but that looks unmaintained).

**This would help us detect legitimate bugs** like #294121, as well as potentially improving the quality of code included through this option.

Related: #21166

A similar idea would be to ShellCheck the Bash equivalents to these options (and Zsh's, once ShellCheck supports it; other shells might be worth investigating).

## Tasks

- [ ] Find Bashisms used in these options and fix them
- [ ] Add an activation script which runs ShellCheck on these options
    - [ ] Maybe add `# shellcheck shell=sh` near the top of the files that these get written to?
- [ ] Make it configurable by an option (off by default until we can reasonably assume all Bashisms/other issues are fixed)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360637
