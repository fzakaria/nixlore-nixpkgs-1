From: "nk-boyle" <nk-boyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: macvim
Date: Sat, 19 Apr 2025 05:35:34 +0000
Message-ID: <399964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399964
X-GitHub-Login: nk-boyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
nix-shell -p macvim
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
last 25 log lines:
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/ex.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/view.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/rVim.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/rview.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/gVim.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/gview.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/rgVim.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/rgview.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/gVimdiff.1
       > creating link /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/man/tr.UTF-8/man1/eview.1
       > if test -n "" -a -f po/Makefile; then \
       >    cd po; make prefix=/nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179 LOCALEDIR=/nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/lang \
       >    INSTALL_DATA=cp FILEMOD=644 install; \
       > fi
       > if test -d ../runtime/lang; then \
       >    cp ../runtime/lang/README.txt ../runtime/lang/*.vim /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/lang; \
       >    cp -r ../runtime/lang/macvim_menu /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/lang; \
       >    chmod 644 /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/lang/README.txt /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/lang/*.vim /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/lang/macvim_menu/*.vim; \
       > fi
       > if test -d ../runtime/keymap; then \
       >    cp ../runtime/keymap/README.txt ../runtime/keymap/*.vim /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/keymap; \
       >    chmod 644 /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/keymap/README.txt /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/MacVim.app/Contents/Resources/vim/vim91/keymap/*.vim; \
       > fi
       > make[1]: Leaving directory '/private/tmp/nix-build-macvim-179.drv-0/source/src'
       > error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/2pzcfac8hrvkhx1ivspy5lpbvg12rdn3-macvim-179/Applications/MacVim.app/Contents/MacOS/Vim (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
       For full logs, run:
         nix log /nix/store/dpxzwpay0kign9rz1hp6v98vizyls8zm-macvim-179.drv
```

### Additional context

This appears to be a regression on an issue that was fixed in #73592 for issue #73514

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0d3h8gi2q46fb4l563h6pginjw2a90r4-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399964
