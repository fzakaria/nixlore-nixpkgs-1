From: "ayles" <ayles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Capabilities and executables
Date: Sun, 18 Feb 2024 00:13:14 +0000
Message-ID: <289640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289640
X-GitHub-Login: ayles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was trying to set CAP_SYS_NICE capability for Hyprland as it can then change the scheduling policy to RR.
I did this using `security.wrappers`, tried it and it was working.
But then I noticed something strange - `steam-run` couldn't run anything because of
`Unexpected capabilities but not setuid, old file caps config?`.
It turns out that `security.wrappers` use ambient capability set to transfer them to execve-d binary.
Sounds fine, but it is currently impossible to set capabilities that don't apply to every child.
I am guessing that ambient is used because of wrappers and/or to not change capabilities of the original exe.
But maybe there is other way around this issue, say by seting "inherit all" capabilities on each wrapper?

I haven't spend much time searching for possible better solutions and perhaps there is some way around (for example - call setcap on Hyprland binary itself and it's wrapper). But that does not seem like a good solution also.

So I am wondering, if this is a well-known issue and there is just no simple solution, or maybe there are thoughts on this?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Grant any WM/DE any capabilities using `security.wrappers`
2. Run `getpcaps $$` in your shell and see smth like `cap_setpcap=i cap_YOURCAP=eip`

### Expected behavior
Capabilities are set as if they were set on the original exe file (and, most importantly, are not propagated to arbitary child processes)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289640
