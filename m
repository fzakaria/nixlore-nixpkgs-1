From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zig.hook causes AccessDenied in development shells
Date: Mon, 27 Nov 2023 13:25:04 +0000
Message-ID: <270415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270415
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In a development shell created with `mkShell` that takes build inputs from a derivation that uses `zig.hook`, using Zig commands such as `zig build` and `zig translate-c` fails with `error: AccessDenied`. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write a derivation that uses `zig.hook`
2. Create a shell that includes said derivation in `inputsFrom`
3. Enter the shell and run any Zig command

### Expected behavior
Zig project builds with no issue.

### Additional context
The issue seems to be coming from the hook itself as using `zig` instead of `zig.hook` works fine. Adding `zig` alongside `zig.hook` does not help.

### Notify maintainers

@AndersonTorres @figsoda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2-cachyos, NixOS, 24.05 (Uakari), 24.05.20231124.0bd59c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270415
