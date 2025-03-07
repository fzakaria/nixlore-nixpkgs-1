From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty: version 0.39.1 fails to build on aarch64-darwin (Darwin with Home-Manager)
Date: Fri, 07 Mar 2025 20:28:28 +0000
Message-ID: <388020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388020
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Kitty does not build on Darwin / Home-Manager Apple M1

### Steps to reproduce

First encountered via home-manager with config
```
  programs.kitty = {
    enable = true;
    font = {
      name = "Hack";
      size = 12;
    };
    shellIntegration.enableZshIntegration = config.programs.zsh.enable;
    shellIntegration.enableBashIntegration = config.programs.bash.enable;
    settings = {
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      background_opacity = "0.95";
      scrollback_lines = 10000;
      enable_audio_bell = "no";
      shell_integration = "enabled";
    };
    keybindings = {
      "ctrl+shift+t" = "launch --cwd=current --type=tab";
    };
  };
```
Removed that config entry and replaced with
```
home.packages = [ pkgs.kitty ];
```
and the same error was generated.

Subsequently, removed that config entry and moved the call to the package out of home-manager directly to nix-darwin
```
environment.systemPackages = [ pkgs.kitty ];
```
which yielded the same error.

### Expected behaviour

Build and Install

### Screenshots

_No response_

### Relevant log output
```console
building the system configuration...
warning: Git tree '/etc/nix-darwin' is dirty
error: builder for '/nix/store/k6iqxlmc9dk3s6qiimpmf6bcll8p0nk0-kitty-0.39.1.drv' failed with exit code 2;
       last 25 log lines:
       >   File "/private/tmp/nix-build-kitty-0.39.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 167, in test_ssh_leading_data
       >     self.ae(pty.screen_contents(), 'UNTAR_DONE\nld:before_tarfile')
       >     pty = <kitty_tests.PTY object at 0x119ebcec0>
       >     script = 'echo "ld:$leading_data"; exit 0'
       >     self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_leading_data>
       >     sh = 'zsh'
       >     tdir = '/private/tmp/nix-build-kitty-0.39.1.drv-0/tmpyu1d8hhv'
       > AssertionError: 'cat: /private/tmp/nix-build-kitty-0.39.1.[294 chars]file' != 'UNTAR_DONE\nld:before_tarfile'
       > - cat: /private/tmp/nix-build-kitty-0.39.1.drv-0/tmpyu1d8hhv/.aws/access-key_txt:
       > - No such file or directory
       > - cat: /private/tmp/nix-build-kitty-0.39.1.drv-0/tmpyu1d8hhv/.aws/secret-key_txt:
       > - No such file or directory
       > - /nix/store/jjjs6shy2lhfac4jwqkf1k0gi56gz45f-set-environment:30: command not foun
       > - d: nproc
       >   UNTAR_DONE
       >   ld:before_tarfile
       >
       >
       > ----------------------------------------------------------------------
       > Ran 147 tests in 98.630s
       >
       > FAILED (failures=1, errors=4, skipped=3)
       > All Go tests succeeded, ran in 99.2 seconds
       > Error: Some tests failed!
       > make: *** [Makefile:16: test] Error 1
       For full logs, run 'nix log /nix/store/k6iqxlmc9dk3s6qiimpmf6bcll8p0nk0-kitty-0.39.1.drv'.
error: 1 dependencies of derivation '/nix/store/6q3p8zfxyh2h47as91yjzc82shscm09i-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pakh16z4j7w8hnhhpzy7wbgx1iaid4qb-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lna73ir9qx4n3fvfkym3xl9kl2myq1hg-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0dqsds2wqpr417icjzi6v2bpld7fwcnz-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qkxg1vv1kk7c85gv9xbvp75ag3g38vi2-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bj0913f1asjchifkz00anypw9cgk06lv-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1k8z3faqnyawik4cgxc0fy8sx27qslb5-activation-gesker.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jsdcngdn3n3nwzr3fjfp54vmsqddcw8d-darwin-system-25.05.adf5c88.drv' failed to build
```
### Additional context

Using the same home-manager config on NixOS x86-64 with no issue.
home-manager is a module of nix-darwin.

There is one other open issue, #353489, related to earlier version of kitty 0.37.0 not building on nix-darwin but that error appears to be different.

### System metadata
```
bash-3.2$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/xq5rfjj1z2r8yx338arajg5vwsxh1fri-source`
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@tex
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388020
