From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stress-ng: Missing --gpu support
Date: Wed, 15 May 2024 12:34:56 +0000
Message-ID: <311932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311932
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `--gpu` flag does not work because a few dependencies are missing.

### Steps To Reproduce
Steps to reproduce the behavior:

```txt
nix run -- nixpkgs/f1010e04#stress-ng --gpu 1
stress-ng: info:  [401459] defaulting to a 1 day, 0 secs run per stressor
stress-ng: info:  [401459] dispatching hogs: 1 gpu
stress-ng: info:  [401470] gpu: this stressor is not implemented on this system: x86_64 Linux 6.1.90 gcc 13.2.0 (built without EGL/egl.h, EGL/eglext.h, GLES2/gl2.h or gbm.h)
stress-ng: info:  [401459] skipped: 1: gpu (1)
stress-ng: info:  [401459] passed: 0
stress-ng: info:  [401459] failed: 0
stress-ng: info:  [401459] metrics untrustworthy: 0
stress-ng: info:  [401459] successful run completed in 0.00 secs
```

### Additional context
Adding `libglvnd` and `mesa` to `buildInputs` works, but I think this may cause issues for other users?  

### Notify maintainers
@c0bw3b 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 24.05 (Uakari), 24.05.20240509.f1010e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/asymc3nsl739p1wwr0w6xbjnqs3qb94p-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311932
