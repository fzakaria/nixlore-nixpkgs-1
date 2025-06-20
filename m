From: "azizk" <azizk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyinfra: test_put_file_sudo fails
Date: Fri, 20 Jun 2025 13:32:47 +0000
Message-ID: <418447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418447
X-GitHub-Login: azizk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

In my channels `nixos-24.05` is listed, but I'm actually using flakes with `nixos-24.11` for my system and `nixos-unstable` to install pyinfra. The update isn't successful because of the `test_put_file_sudo` pyinfra test.

### Steps to reproduce

In my flake inputs I only have: `{nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11"; unstable.url = "github:nixos/nixpkgs/nixos-unstable";}`

In my configuration in `systemPackages` I have: `unstable_pkgs.pyinfra`

I execute: `sudo nixos-rebuild switch --flake .#clevo`

The update stops and the log information I pasted below is shown.

### Expected behaviour

Should install

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/87mkkwkmv3cpl7xrbk8qd2v0l48yngyd-python3.13-pyinfra-3.2.drv' failed with exit code 1;
       last 25 log lines:
       > tests/test_facts.py: 48 warnings
       >   /build/source/pyinfra/facts/files.py:77: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
       >     return datetime.utcfromtimestamp(value)
       >
       > tests/test_facts.py::sysvinit.InitdStatus::test_sysvinit.InitdStatus_services
       >   /build/source/tests/test_facts.py:51: UserWarning: No command set for test: services (got "
       >           for SERVICE in `ls /etc/init.d/`; do
       >               _=`cat /etc/init.d/$SERVICE | grep "### BEGIN INIT INFO"`
       >
       >               if [ "$?" = "0" ]; then
       >                   STATUS=`/etc/init.d/$SERVICE status`
       >                   echo "$SERVICE=$?"
       >               fi
       >           done
       >       ")
       >     warnings.warn(
       >
       > tests/test_operations.py::git.config::test_git_config_add_existing_multi_value
       >   /build/source/tests/test_operations.py:150: UserWarning: No noop_description set for test: git.config/add_existing_multi_value.json (got "git config key is set to value")
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_connectors/test_ssh.py::TestSSHConnector::test_put_file_sudo - AssertionError: expected call not found.
       > ========== 1 failed, 1108 passed, 15 deselected, 53 warnings in 7.29s ==========
       For full logs, run 'nix log /nix/store/87mkkwkmv3cpl7xrbk8qd2v0l48yngyd-python3.13-pyinfra-3.2.drv'.
error: 1 dependencies of derivation '/nix/store/g9hpjwg1kqzmr4pmndqlh9jz02r9i203-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rdfq7q6xrs7scc8k9pns11nmlifqxczy-nixos-system-nixos-24.11.20250619.d883b62.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 24.11 (Vicuna), 24.11.20250619.d883b62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.05, unstable"`
 - nixpkgs: `/nix/store/kr7k644p5ajrm7ycm0jxd3xr120klzjn-source`
```

### Notify maintainers

@totoroot 👋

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418447
