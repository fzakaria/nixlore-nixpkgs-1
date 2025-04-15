From: "cnnrro" <cnnrro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia-container-toolkit: passthrough fails when using podman with --userns=auto option
Date: Tue, 15 Apr 2025 03:59:16 +0000
Message-ID: <398759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398759
X-GitHub-Login: cnnrro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

After having setup NVIDIA hardware options, running podman with the `--userns=auto` option fails. This can be resolved by uid mapping host root into the container:

```
[root@nixos:~]# podman run --userns=host --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 3070 Ti Laptop GPU (UUID: GPU-5a57bb7e-a5cb-146f-cdb0-488ec7e7f533)

[root@nixos:~]# podman run --userns=auto --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
Error: OCI runtime error: crun: {"msg":"error executing hook `/nix/store/nrxa4my3yc956ch7l3p2wnfhshvd1wj1-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk` (exit code: 1)","level":"error","time":"2025-04-15T03:49:06.192507Z"}

[root@nixos:~]# podman run --userns='auto:uidmapping=0:@0:1' --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 3070 Ti Laptop GPU (UUID: GPU-5a57bb7e-a5cb-146f-cdb0-488ec7e7f533)
```

I'm uncertain if this is some kind of limitation, or if this an unexpected edge case that can be resolved somehow.

### Steps to reproduce

1. Make sure there is a `containers` user as podman expects for --userns=auto calls:

```nix
  users.users.containers = {
    # used by podman for rootful --userns=auto calls
    isSystemUser = true;
    group = "containers";

    autoSubUidGidRange = false;
    subUidRanges = [{ startUid = 600100001; count = 65536*10000; }];
    subGidRanges = [{ startGid = 600100001; count = 65536*10000; }];
  };
  users.groups.containers = {};
```

2. Confirm the setup is working with `podman run --userns=auto --rm ubuntu echo "test"`
3. Configure NVIDIA as per wiki guidelines
4. Confirm NVIDIA device is configured as expected with `nvidia-smi`
3. Run the provided podman commands

### Expected behaviour

GPU passthrough to containers would work even with --userns=auto

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `""`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398759
