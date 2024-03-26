From: "vncsb" <vncsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: impacket: Error when running "example" scripts from the command line.
Date: Tue, 26 Mar 2024 14:23:42 +0000
Message-ID: <299206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299206
X-GitHub-Login: vncsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running various example scripts from the `impacket` package at the command line, we are faced with the following error, this example is running the `psexec.py` script:
```console
[nix-shell:~]$ psexec.py
Traceback (most recent call last):
  File "/nix/store/clcl35gymxwz3iywwh5fnkzd3mcnlcml-python3.11-impacket-0.11.0/bin/.psexec.py-wrapped", line 34, in <module>
    from impacket import version, smb
  File "/nix/store/clcl35gymxwz3iywwh5fnkzd3mcnlcml-python3.11-impacket-0.11.0/lib/python3.11/site-packages/impacket/version.py", line 10, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Get the master version of the `impacket` package:
```console
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p python3Packages.impacket
```
2. Run any of the "example" scripts (`psexec.py`)

### Expected behavior
When running `psexec.py` or other available scripts without arguments it should show us the help message.

### Additional context
Some places of the `impacket` codebase uses the `pkg_resources` module of `setuptools`. As far as I understood, `pkg_resources` is used at runtime and in #281309 the `setuptools` dependence was moved to `nativeBuildInputs` leaving `pkg_resources` not acessible at runtime anymore. I have confirmed locally that adding `setuptools` back to `propagatedBuildInputs` fixes the error but I am not sure if this is the best approach.

### Screenshots
![psexec-error](https://github.com/NixOS/nixpkgs/assets/19562240/700c614e-b3f7-42c2-99e9-68ba6835f675)
*No `setuptools` in the environment*

![psexec-success](https://github.com/NixOS/nixpkgs/assets/19562240/70d2ed03-df64-48ab-a420-bf77fc28cbe3)
*Adding `setuptools` to the environment resolves the issue*

### Notify maintainers
@fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info
copying path '/nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299206
