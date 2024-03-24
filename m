From: "Ka-lua" <Ka-lua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gedit is missing the pycairo dependency
Date: Sun, 24 Mar 2024 19:46:40 +0000
Message-ID: <298716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298716
X-GitHub-Login: Ka-lua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
- Gedit is missing the pycairo dependency (python311Packages.pycairo specifically in my case)
- I'm on the unstable channel
- I'm new to nix, so maybe an indirect dependency is missing the pycairo dependency instead

### Steps To Reproduce
1. Open a terminal
2. Start `gedit`
3. It will periodically (~1 per second) print the error message `TypeError: Couldn't find foreign struct converter for 'cairo.Context'`
4. I see no errors with: `nix-shell -p python311Packages.pycairo --run gedit`.

### Expected behavior
No error message should be printed.

### Additional context
I'm using the Nix package manager on Manjaro Linux.

### Notify maintainers
@bobby285271

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
/nix/store/88hr9j7a1r9qrvv7xnfyjmd1ww459krl-nix-info
copying path '/nix/store/88hr9j7a1r9qrvv7xnfyjmd1ww459krl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.19-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/nix/store/r66pr19ny80412ghfmn4wa9a8yzxj3c7-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298716
