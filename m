From: "tomerleib" <tomerleib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli: Fails to install on aarch64-darwin
Date: Mon, 10 Feb 2025 17:22:40 +0000
Message-ID: <380944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380944
X-GitHub-Login: tomerleib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I've created a fresh nix shell on my Macbook Pro and attempted to install `azure-cli`.
The installation is failing at the test steps with the following line:
`msal_extensions/osx.py:230: KeychainError`

The full log is attached.

[python3.12-msal-extensions-1.2.0.log](https://github.com/user-attachments/files/18738046/python3.12-msal-extensions-1.2.0.log)

### Steps to reproduce

* Run `nix-shell -p azure-cli` and it will error out

### Expected behaviour

azure-cli package will be installed.

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/yy6sa0lqjpbz1c098zj36a1jxkpn7rqc-python3.12-msal-extensions-1.2.0.drv' failed with exit code 1;
       last 25 log lines:
       >                 self._ref,
       >                 len(service),
       >                 service,
       >                 len(account_name),
       >                 account_name,
       >                 len(value),
       >                 value,
       >                 None
       >             )
       >
       >             if add_exit_status:
       > >               raise KeychainError(exit_status=add_exit_status)
       > E               msal_extensions.osx.KeychainError
       >
       > msal_extensions/osx.py:230: KeychainError
       > =============================== warnings summary ===============================
       > tests/test_agnostic_backend.py::test_file_not_found_error_is_not_raised
       >   /nix/store/rdmfxrkvwqn22327c6mqs280sck620fm-python3.12-msal-1.31.1/lib/python3.12/site-packages/msal/token_cache.py:164: DeprecationWarning: Use list(search(...)) instead to explicitly get a list.
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_macos_backend.py::test_keychain_roundtrip - msal_extensions.osx.KeychainError
       > FAILED tests/test_persistence.py::test_keychain_persistence - msal_extensions.osx.KeychainError
       > ======= 2 failed, 8 passed, 5 skipped, 3 deselected, 1 warning in 16.22s =======
       For full logs, run:
         nix-store -l /nix/store/yy6sa0lqjpbz1c098zj36a1jxkpn7rqc-python3.12-msal-extensions-1.2.0.drv
error: 1 dependencies of derivation '/nix/store/jbs64sl0i09cm5qfhi0diagb2gjxfmgv-python3.12-azure-cli-2.68.0.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/yqlf9nmfxzpy4p0pzzqd8rs1xvmmxg0s-nixpkgs/nixpkgs`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/380944
