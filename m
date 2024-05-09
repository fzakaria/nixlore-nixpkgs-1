From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hashcat with CUDA is broken
Date: Thu, 09 May 2024 00:05:43 +0000
Message-ID: <310234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310234
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to run hashcat with CUDA results in the CUDA stub driver being loaded because `/run/opengl-driver/lib` is not on `LD_LIBRARY_PATH`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable `nixpkgs.config.cudaSupport = true`
2. use the hashcat package
3. run hashcat

### Expected behavior
`/run/opengl-driver/lib` should be added to the `LD_LIBRARY_PATH` automatically so that hashcat runs.

### Screenshots
```console
> hashcat hash.txt
hashcat (6.2.6) starting in autodetect mode

cuDriverGetVersion(): 34

Started: Thu May  9 01:59:22 2024
Stopped: Thu May  9 01:59:22 2024
```
![Screenshot of the terminal output above](https://img.janrupf.net/i/4bko2.png)

### Additional context
The package seems to try to add the OpenGL run path, but it doesn't work (for some reason?).

See here:
https://github.com/NixOS/nixpkgs/blob/9a35766bd30c07f39c881fc439db65ee1fff65b2/pkgs/tools/security/hashcat/default.nix#L71-L76

### Notify maintainers
@felixalbrigtsen @kierdavis @zimbatm

### Metadata
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 24.05 (Uakari), 24.05.20240502.63c3a29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/p69bcs7ma6ijj8v9xsrg3nq3nn8ryn95-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310234
