From: "s1n7ax" <s1n7ax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: reliable downloads for large blobs (e.g. 4GiB)
Date: Sun, 14 Jan 2024 05:11:04 +0000
Message-ID: <281101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281101
X-GitHub-Login: s1n7ax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing 'curl: (56) Recv failure: Connection reset by peer' error for large packages

## Platform

- [x] Linux: NixOS 23.05
- [ ] macOS
- [ ] WSL

## Additional information

I installed NixOS version `23.05` and so far I could 99% of the packages on `NixOS`, `nix-shell`, and `home-manger`. However, I tried installing `davinci-resolve` and it failed due to `Connection reset by peer` error. Interestingly, this occurs after at lease 1/2 of the content is already downloaded. I have a pretty garbage internet (5Mbps download) but I have checked whether I'm connected to internet or not at the time of this error and I was.

I faced this for the first time when I was using `23.05` channel (At the time, it was the stable channel). [Here is the reddit post](https://www.reddit.com/r/NixOS/comments/15skxpj/connection_reset_by_peer_error_when_installing/) I created 5 months ago. I was trying to install `davinci-resolve` and I have tried more than 5 times but failed consistently. Alternatively, I [created a flake](https://github.com/s1n7ax/nix-flakes/blob/0996d856a9d8f23b3c5b437e295c3ee5962b7d91/davinci-resolve/davinci-resolve.nix) to use `axel` instead of `curl` and it works perfectly.

Now I'm using `23.11` channel and I have upgraded all the packages. Once again I wanted to install `cudatoolkit` this time in a `nix-shell` so I followed [CUDA wiki](https://nixos.wiki/wiki/CUDA) from NixOS. Once again, cuda fails consistently. This time, from the log I can see, it has downloaded the content 100%. As a solution, I once again used `axel` and once again It worked perfectly.
```
{ pkgs ? import <nixpkgs> {
  overlays = [
    (final: prev: {
      cudatoolkit = prev.cudatoolkit.overrideAttrs (finalAttrs: previousAttrs: {
        pname = previousAttrs.pname;
        src = pkgs.runCommand "${previousAttrs.pname}.run" {
          nativeBuildInputs = [ pkgs.axel ];
          outputHashMode = previousAttrs.src.outputHashMode;
          outputHashAlgo = previousAttrs.src.outputHashAlgo;
          outputHash = previousAttrs.src.outputHash;
        } ''
          axel \
            --num-connections=10 \
            --verbose \
            --insecure \
            --output "$out" \
            "${previousAttrs.src.url}"
        '';
      });
    })
  ];
} }:
```
I added `cudaPackages.cudnn` to the same `shell.nix` file. The `src` is around 900MB but it got downloaded and installed without any issue using `curl` (I figured that just looking at the log it looks like `curl` output).

So, I'm suspecting that there is something wrong downloading large files.

## Output

Output
In following log, it has downloaded 1/2 of the content but I have had situation where log shows received content is equal to total but it kinda hangs there for few minutes and fail with `Connection reset by peer` error.
```text
[1/0/3 built, 4 copied (183.8/183.8 MiB), 42.8 MiB DL] building cuda_11.8.0_520.61.05_linux.run:                                  Dload  Upload   Total   Spent    Left
error: builder for '/nix/store/idz14mzbsv4k5v5ims095jcjk2r50glr-cuda_11.8.0_520.61.05_linux.run.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://developer.download.nvidia.com/compute/cuda/11.8.0/local_installers/cuda_11.8.0_520.61.05_linux.run
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >  49 4135M   49 2044M    0     0   772k      0  1:31:20  0:45:08  0:46:12     0
       > curl: (56) Recv failure: Connection reset by peer
```
## Priorities

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281101
