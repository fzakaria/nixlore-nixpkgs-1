From: "addy419" <addy419@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ROCmPackages.hipfort : hipconfig not found
Date: Sun, 09 Mar 2025 22:31:10 +0000
Message-ID: <388548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388548
X-GitHub-Login: addy419
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Hi, I am facing an issue where `hipfc` is unable to see `hipconfig` in `/opt/rocm/hip/bin`. Here's the terminal output:

```sh
~ ➜ ls /opt/rocm/hip/bin
clinfo  hipcc.bin                  hipcc.pl   hipconfig.bin  hipdemangleatp  hipvars.pm             rocminfo  roc-obj-extract
hipcc   hipcc_cmake_linker_helper  hipconfig  hipconfig.pl   hipfc           rocm_agent_enumerator  roc-obj   roc-obj-ls

~ ➜ /opt/rocm/hip/bin/hipfc fortran.f90
ERROR: hipconfig not found at /opt/rocm/bin/hipconfig
       Please install ROCm hip
```

And my config:
```nix
  # HIP
  systemd.tmpfiles.rules =
  let rocmEnv = pkgs.symlinkJoin {
      name = "rocm-combined";
      paths = with pkgs.rocmPackages; [
        clr
        hipfort
      ];
    };
      in [
    "L+    /opt/rocm/hip   -    -    -     -    ${rocmEnv}"
  ];
```

### Steps to reproduce

Try to compile something with hipcc or hipfc

### Expected behaviour

ROCm is found and compilation proceeds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 24.11 (Vicuna), 24.11.20250221.11415c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/sbjlznsffq2hi8d44cjwk2mkw0pxy471-source`

### Notify maintainers

@Madouura @Flakebi @mschwaig 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/388548
