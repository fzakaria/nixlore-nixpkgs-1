From: "fursman" <fursman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openai (fails 2 tests)
Date: Tue, 13 Feb 2024 00:16:13 +0000
Message-ID: <288420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288420
X-GitHub-Login: fursman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1.Using Python 9, 10, or 11 build *openai* or python311Packages.openai

### Build log
```
building the system configuration...
error: builder for '/nix/store/h30qvg7ljal0h204adyv4ibmc8pxbhm5-python3.11-openai-1.11.1.drv' failed with exit code 1;
       last 10 log lines:
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > =========================== short test summary info ============================
       > FAILED tests/test_client.py::TestOpenAI::test_copy_build_request - AssertionError
       > FAILED tests/test_client.py::TestAsyncOpenAI::test_copy_build_request - AssertionError
       > ======================== 2 failed, 235 passed in 8.33s =========================
       > /nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/h30qvg7ljal0h204adyv4ibmc8pxbhm5-python3.11-openai-1.11.1.drv'.
error: 1 dependencies of derivation '/nix/store/yqamgdz6nhh3mfzyx4cg6595sl0r9260-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/96dydk91fhfq3nf431wx1qs3nb378xk9-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w2bfqmbrsaw01dg4hhaywh5mprsbgpr6-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lmak5a20d1ym4hkv5s3s84x3s4n6jv17-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dbladn1bd4ypxh43a5vs2lwplsfn2x7m-nixos-system-Blade-24.05.20240210.d934204.drv' failed to build
```
### Additional context

        home.packages = with pkgs; [
          (python3.withPackages (ps: with ps; [ openai ]))
          openai

either of the above (as a python package or directly as a NixOS package) produces the same results

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240210.d934204`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288420
