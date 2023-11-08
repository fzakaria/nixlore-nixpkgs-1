From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llama-cpp (with cudaSupport enabled)
Date: Wed, 08 Nov 2023 04:57:58 +0000
Message-ID: <266184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266184
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add override to enable cudaSupport:
```nix
(self: super: {
  llama-cpp = super.llama-cpp.override {
    cudaSupport = true;
  };
})
```
2. Add `llama-cpp` to `environment.systemPackages`, or trigger build manually.

### [Build log](https://gist.github.com/alxpettit/a9a6561c6ba63620d7616609ca474f30)

### Additional context

System `nixpkgs` on rev cac8c76f21fccba39376504e18c23f7e18fd8419

### Notify maintainers

@dit7ya @elohmeier

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.05 (Stoat), 23.05.20231105.aeefe20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266184
