From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libshiboken6.abi3.so.6.6 missing in path or nixpkgs itself
Date: Tue, 21 Nov 2023 11:03:21 +0000
Message-ID: <268934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268934
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unable to run programs that depend on the `libshiboken6.abi3.so.6.6` library. I get following error:
```
ImportError: libshiboken6.abi3.so.6.6: cannot open shared object file: No such file or directory
```

I've found the following code that seems relevant but I'm unsure what to make of it.
https://github.com/NixOS/nixpkgs/blob/98405dd2bd8c647c1ee43c1350352609b924359b/pkgs/development/python-modules/shiboken6/default.nix#L50-L60

I've tried using `nix-locate` to find this library (along with `libmimerapi.so`) but it couldn't find them anywhere in nixpkgs.

Pinging @gebner @Enzime, since they maintain the `shiboken6` package.

### Steps to reproduce
Build a package which requires this lib and it will give the aforementioned error when running it.
A package I've built that requires this: https://github.com/GetPsyched/homeless-shelter/blob/master/packages/nexus.nix

## Technical details

- system: `"x86_64-linux"`
- host os: `Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11.20231102.fa804ed`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.17.1`
- nixpkgs: `/nix/store/a56i1y5js340dn1w9r767a8jp34k31n4-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268934
