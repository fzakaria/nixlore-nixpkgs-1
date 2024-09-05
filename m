From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: unstable-2023-11-10 -> unstable-2024-04-09; update CUDA packaging
Date: Thu, 05 Sep 2024 21:44:16 +0000
Message-ID: <339911.c2332678432@nixpkgs.nixlore.dev>
In-Reply-To: <339911@nixpkgs.nixlore.dev>
References: <339911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339911#issuecomment-2332678432
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs on my `x86_64-linux` machine:

```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nix run --impure -L -v .#gpu-burn -- -l
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
ID 0: NVIDIA GeForce RTX 4090, 25289MB

[connorbaker@nixos-desktop:~/nixpkgs]$ nix run --impure -L -v .#gpu-burn -- -m 2048
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Run length not specified in the command line. Using compare file: /nix/store/ish3nyshdbisvdawnxn4ym6r7050m7aw-gpu-burn-unstable-2024-04-09/share/compare.ptx
Burning for 10 seconds.
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-ca874d65-71c7-ddce-a6e4-2f9f1079af48)
Initialized device 0 with 24118 MB of memory (23713 MB available, using 2048 MB of it), using FLOATS
Results are 268435456 bytes each, thus performing 6 iterations
20.0%  proc'd: 72 (58535 Gflop/s)   errors: 0   temps: 34 C 
	Summary at:   Thu Sep  5 09:42:58 PM UTC 2024

30.0%  proc'd: 126 (59094 Gflop/s)   errors: 0   temps: 34 C 
	Summary at:   Thu Sep  5 09:42:59 PM UTC 2024

50.0%  proc'd: 234 (58531 Gflop/s)   errors: 0   temps: 34 C 
	Summary at:   Thu Sep  5 09:43:01 PM UTC 2024

60.0%  proc'd: 288 (59082 Gflop/s)   errors: 0   temps: 61 C 
	Summary at:   Thu Sep  5 09:43:02 PM UTC 2024

80.0%  proc'd: 402 (60244 Gflop/s)   errors: 0   temps: 61 C 
	Summary at:   Thu Sep  5 09:43:04 PM UTC 2024

100.0%  proc'd: 510 (59605 Gflop/s)   errors: 0   temps: 61 C 
	Summary at:   Thu Sep  5 09:43:06 PM UTC 2024

100.0%  proc'd: 564 (59581 Gflop/s)   errors: 0   temps: 63 C 
Killing processes with SIGTERM (soft kill)
Freed memory for dev 0
Uninitted cublas
done

Tested 1 GPUs:
	GPU 0: OK
```
