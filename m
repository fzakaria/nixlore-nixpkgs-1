From: "AxiteYT" <AxiteYT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ollama when specifying acceleration as rocm
Date: Tue, 19 Mar 2024 02:15:15 +0000
Message-ID: <297081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297081
X-GitHub-Login: AxiteYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set services.ollama.acceleration = "rocm";
**OR**
2. Set acceleration = "rocm" via override

### Build log

```
[buildErrorOllama.log](https://github.com/NixOS/nixpkgs/files/14644421/buildErrorOllama.log)

```

### Notify maintainers
@abysssol
@dit7ya 
@elohmeier

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240316.c75037b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/7ay2dd0w41iqvrnkx19v4vf4f5kkxvc2-source`

```console
[user@system:~]$ sudo nixos-rebuild switch --flake .

/nix/store/4cw0pwflq2fmb9hpm140ddywn7aiy949-rocm-comgr-5.7.1/lib/libamd_comgr.so.2
/nix/store/637pjyhpg2lyw57pzx7d5jr01f5bxmid-rocm-runtime-5.7.1/lib/libhsa-runtime64.so.1
/nix/store/pda887ll2x0fv5hsshq993lz35qibyjm-libdrm-2.4.120/lib/libdrm_amdgpu.so.1
/nix/store/qgw460dph1xrmjmlcn3j0i4fczabjp9c-rocm-llvm-libunwind-5.7.1/lib/libunwind.so.1
+ echo 'ERROR: deps file short'
ERROR: deps file short
+ exit 1
llm/generate/generate_linux.go:3: running "bash": exit status 1
/nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297081
