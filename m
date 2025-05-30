From: "jacks0n9" <jacks0n9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evillimiter: fails to run on x86_64-linux
Date: Fri, 30 May 2025 04:15:34 +0000
Message-ID: <412239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412239
X-GitHub-Login: jacks0n9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After creating a shell with `nix-shell -p evillimiter` with no errors, running the `evillimiter` command both as root and non-root will lead to an exception as soon as it runs.

The `pkg_resources` module is part of the setuptools package and it seems peculiar that I am getting this error given that `setuptools-scm` is named in the build dependencies. Initially, I thought this was because the separation between built and runtime dependencies can be a bit murky in interpreted languages such as python so, within my current shell, I made another shell with setuptools using the command `nix-shell -p python312Packages.setuptools`. This time, I was presented with the title screen and a message telling me to run the program with elevated permissions, as seen here:
```

███████╗██╗   ██╗██╗██╗       ██╗     ██╗███╗   ███╗██╗████████╗███████╗██████╗ 
██╔════╝██║   ██║██║██║       ██║     ██║████╗ ████║██║╚══██╔══╝██╔════╝██╔══██╗
█████╗  ██║   ██║██║██║       ██║     ██║██╔████╔██║██║   ██║   █████╗  ██████╔╝
██╔══╝  ╚██╗ ██╔╝██║██║       ██║     ██║██║╚██╔╝██║██║   ██║   ██╔══╝  ██╔══██╗
███████╗ ╚████╔╝ ██║███████╗  ███████╗██║██║ ╚═╝ ██║██║   ██║   ███████╗██║  ██║
╚══════╝  ╚═══╝  ╚═╝╚══════╝  ╚══════╝╚═╝╚═╝     ╚═╝╚═╝   ╚═╝   ╚══════╝╚═╝  ╚═╝
                by bitbrute  ~  limit devices on your network :3
                                    v1.5.0


ERR  run as root.
```
During this run, there were no further errors or output, and the above is the command's output in its entirety. Unfortunately, upon running the command as root with `sudo evillimiter`, I was again presented with the exact same `ModuleNotFoundError` as detailed above. I tried the same process but with `python312Packages.setuptools-scm` instead of `python312Package.setuptools` and got the same error. I don't know why this error is occurring, especially as when I run the command `python3.12` to run an interactive REPL and input the code `import setuptools` I get no errors, only a deprecation warning.

### Steps to reproduce

1. Run the command `nix-shell -p evillimiter`
2. Within the newly created shell, run the command `evillimiter`

### Expected behaviour

The program opens to the user interface and presents options for actions to take with no errors.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/0bx974444x7xmmq1na1fwdp61c5mvzni-evillimiter-1.5.0/bin/.evillimiter-wrapped", line 6, in <module>
    from evillimiter.evillimiter import run
  File "/nix/store/0bx974444x7xmmq1na1fwdp61c5mvzni-evillimiter-1.5.0/lib/python3.12/site-packages/evillimiter/evillimiter.py", line 7, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250513.adaa24f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source`

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412239
