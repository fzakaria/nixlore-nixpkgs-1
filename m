From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pipe-rename
Date: Sat, 18 Nov 2023 18:44:58 +0000
Message-ID: <268346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268346
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build pipe-rename

### Build log

```
error: builder for '/nix/store/g7cda71s4zbmr4hank30xfccq5i100ci-pipe-rename-1.6.5.drv' failed with exit code 101;
       last 10 log lines:
       >       panic message: `"assertion `left == right` failed\n  left: \".\"\n right: \"./output\""`,
       >  expected substring: `"assertion failed: `(left == right)`"`
       >
       > failures:
       >     test_dot
       >     test_dotdot
       >
       > test result: FAILED. 4 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.35s
       >
       > error: test failed, to rerun pass `--test errors`
       For full logs, run 'nix log /nix/store/g7cda71s4zbmr4hank30xfccq5i100ci-pipe-rename-1.6.5.drv'.
```

### Additional context

Tests are failing [upstream](https://github.com/marcusbuffett/pipe-rename).

### Notify maintainers

@figsoda 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231102.fa804ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268346
