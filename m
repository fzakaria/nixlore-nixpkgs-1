From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apptainer: unbreak --nv
Date: Mon, 08 Jan 2024 17:31:18 +0000
Message-ID: <279235.c1881530105@nixpkgs.nixlore.dev>
In-Reply-To: <279235@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235#issuecomment-1881530105
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ NVIDIA_VISIBLE_DEVICES=all nix run --arg config '{ allowUnfree = true; }' -f . apptainer.gpuChecks.saxpy.unwrapped
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Start
Runtime version: 11080
Driver version: 12030
Host memory initialized, copying to the device
Scheduled a cudaMemcpy, calling the kernel
Scheduled a kernel call
Max error: 0.000000
```


- [ ] `--nvccli` still broken; I don't if I should keep the related patches in this PR, or split out
- [x] nvliblist-based `--nv` works on NixOS, cf. the above

@ShamrockLee @misumisumi I'd appreciate if you could run some tests at this point. It'd also be helpful if somebody could test podman/containerd/etc, though again, it's probably more efficient to split
