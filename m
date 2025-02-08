From: "bartman" <bartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vim-language-server
Date: Sat, 08 Feb 2025 21:37:05 +0000
Message-ID: <380470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380470
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

I'm running home-manager on aarch64.
```
$ nix build 'nixpkgs#vim-language-server'
error: builder for '/nix/store/d3d6hv97ig8wqlvs6mrwr63b1dr1smay-vim-language-server-2.3.1.drv' failed with exit code 1;
       last 10 log lines:

       > found 0 vulnerabilities
Finished npmInstallHook
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/klxsj19vcs0nviwygcmdwj1mfa3zp479-vim-language-server-2.3.1
       > checking for references to /tmp/nix-build-vim-language-server-2.3.1.drv-0/ in /nix/store/klxsj19vcs0nviwygcmdwj1mfa3zp479-vim-language-server-2.3.1...
       > patching script interpreter paths in /nix/store/klxsj19vcs0nviwygcmdwj1mfa3zp479-vim-language-server-2.3.1
       > stripping (with command strip and flags -S -p) in  /nix/store/klxsj19vcs0nviwygcmdwj1mfa3zp479-vim-language-server-2.3.1/lib /nix/store/klxsj19vcs0nviwygcmdwj1mfa3zp479-vim-language-server-2.3.1/bin
       > ERROR: noBrokenSymlinks: the symlink /nix/store/klxsj19vcs0nviwygcmdwj1mfa3zp479-vim-language-server-2.3.1/lib/node_modules/vim-language-server/node_modules/.bin/node-which points to a missing target /nix/store/klxsj19vcs0nviwygcmdwj1mfa3zp479-vim-language-server-2.3.1/lib/node_modules/vim-language-server/node_modules/cross-spawn/node_modules/which/bin/node-which
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/d3d6hv97ig8wqlvs6mrwr63b1dr1smay-vim-language-server-2.3.1.drv'.
```

full logs...
[d3d6hv97ig8wqlvs6mrwr63b1dr1smay-vim-language-server-2.3.1.drv.log](https://github.com/user-attachments/files/18722296/d3d6hv97ig8wqlvs6mrwr63b1dr1smay-vim-language-server-2.3.1.drv.log)


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287999812

### Relevant log output

```console
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/y0ja0hgqy8bmwyj3r2afb814gc5yysmi-vim-language-server-2.3.1
checking for references to /build/ in /nix/store/y0ja0hgqy8bmwyj3r2afb814gc5yysmi-vim-language-server-2.3.1...
patching script interpreter paths in /nix/store/y0ja0hgqy8bmwyj3r2afb814gc5yysmi-vim-language-server-2.3.1
stripping (with command strip and flags -S -p) in  /nix/store/y0ja0hgqy8bmwyj3r2afb814gc5yysmi-vim-language-server-2.3.1/lib /nix/store/y0ja0hgqy8bmwyj3r2afb814gc5yysmi-vim-language-server-2.3.1/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/y0ja0hgqy8bmwyj3r2afb814gc5yysmi-vim-language-server-2.3.1/lib/node_modules/vim-language-server/node_modules/.bin/node-which points to a missing target /nix/store/y0ja0hgqy8bmwyj3r2afb814gc5yysmi-vim-language-server-2.3.1/lib/node_modules/vim-language-server/node_modules/cross-spawn/node_modules/which/bin/node-which
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

_No response_

### System metadata

I'm running home-manager on Ubuntu (aarach64)

```
nix run nixpkgs\#nix-info -- -m
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51+rpt-rpi-2712, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `not found`
```

### Notify maintainers

👋  @doronbehar 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380470
