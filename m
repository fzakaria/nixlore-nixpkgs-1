From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Wed, 03 Jul 2024 19:55:15 +0000
Message-ID: <306730.c2207110846@nixpkgs.nixlore.dev>
In-Reply-To: <306730@nixpkgs.nixlore.dev>
References: <306730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306730#issuecomment-2207110846
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, with https://github.com/NixOS/nixpkgs/pull/323056 in I can finally run the test without modifying the `diskSize` arguments:

```
❯ (nix build --impure .#apptainer.gpuChecks.image-saxpy --print-out-paths ; echo saxpy) | xargs apptainer exec --nv
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
warning: 'http://nixpkgs-cuda.cs-338.someonex.net:38180/nixpkgs-cuda' does not appear to be a binary cache
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Start
Runtime version: 12020
Driver version: 12050
Host memory initialized, copying to the device
Scheduled a cudaMemcpy, calling the kernel
Scheduled a kernel call
Max error: 0.000000
```
