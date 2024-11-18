From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Mon, 18 Nov 2024 11:36:21 +0000
Message-ID: <356803.c2482788905@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2482788905
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chiming in, I can reproduce this aswel, using 5G mobile connection (so no router involved except for my iphone):
```sh
nix build github:nixos/nixpkgs/release-24.05/#python311Packages.dnspython
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: builder for '/nix/store/ar2ryb4ighb0x0wlzkq0yb5947xa8slz-python3.11-dnspython-2.6.1.drv' failed with exit code 1;
       last 10 log lines:
       > E       AssertionError: False is not true
       >
       > tests/test_resolver_override.py:104: AssertionError
       > ----------------------------- Captured stdout call -----------------------------
       > NOT EQUIVALENT
       > [(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8888', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8844', 53, 0, 0))]
       > [(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.8.8', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.4.4', 53, 0, 0))]
       > =========================== short test summary info ============================
       > FAILED tests/test_resolver_override.py::OverrideSystemResolverTestCase::test_basic_getaddrinfo - AssertionError: False is not true
       > ========== 1 failed, 1292 passed, 51 skipped, 1 deselected in 50.36s ===========
       For full logs, run 'nix-store -l /nix/store/ar2ryb4ighb0x0wlzkq0yb5947xa8slz-python3.11-dnspython-2.6.1.drv'.
```
```sh
nix-shell -p nix-info --run "nix-info -m"
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

 ```sh
readlink /nix/var/nix/profiles/per-user/root/channels/nixpkgs
/nix/store/81d6lv96pws78iijmmsra5ql8wxgb1cb-nixpkgs/nixpkgs
```
```sh
cat /nix/store/81d6lv96pws78iijmmsra5ql8wxgb1cb-nixpkgs/nixpkgs/.git-revision
09ec6a0881e1a36c29d67497693a67a16f4da573
```
```sh
dig +short -t AAAA dns.google
2001:4860:4860::8844
2001:4860:4860::8888

dig +short -t A dns.google
8.8.4.4
8.8.8.8
```
