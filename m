From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Mon, 23 Dec 2024 18:22:58 +0000
Message-ID: <366109.c2560130427@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-2560130427
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @sliedes!

Turns out our [nvidia-container-toolkit version](https://github.com/NixOS/nixpkgs/blob/7ecabe016b6aada01b2a651765d7f3e9656912b5/pkgs/by-name/nv/nvidia-container-toolkit/package.nix#L30) is quite old (1.15.0-rc.3).

Looks like the missing `libcuda.so` was fixed in 1.17.0 (https://github.com/NVIDIA/nvidia-container-toolkit/compare/v1.16.2...v1.17.0#diff-f9bb1d7101f90a959d16e109635c8c50d146bc23ac7b4cfdda37fab81858914bR84).

I have tested bumping nvidia-container-toolkit in nixos and certainly it is added after the change:

- Before

```
❯ docker run --rm -it --device=nvidia.com/gpu=all ubuntu:latest ls -1 /nix/store/avgfkx6cww5skkmamnapqjbjzqlr2jk7-nvidia-x11-565.77-6.6.67/lib | grep libcuda.so
libcuda.so.1
libcuda.so.565.77
```

- After

```
❯ docker run --rm -it --device=nvidia.com/gpu=all ubuntu:latest ls -1 /nix/store/avgfkx6cww5skkmamnapqjbjzqlr2jk7-nvidia-x11-565.77-6.6.67/lib | grep libcuda.so
libcuda.so
libcuda.so.1
libcuda.so.565.77
```

**However**, in the updated version, `ldconfig -p` does not report it until `ldconfig` is executed explicitly:

```
❯ docker run --rm -it --device=nvidia.com/gpu=all ubuntu:latest ldconfig -p | grep libcuda
	libcudadebugger.so.1 (libc6,x86-64) => /nix/store/avgfkx6cww5skkmamnapqjbjzqlr2jk7-nvidia-x11-565.77-6.6.67/lib/libcudadebugger.so.1
	libcuda.so.1 (libc6,x86-64) => /nix/store/avgfkx6cww5skkmamnapqjbjzqlr2jk7-nvidia-x11-565.77-6.6.67/lib/libcuda.so.1
```

```
❯ docker run --rm -it --device=nvidia.com/gpu=all ubuntu:latest sh -c 'ldconfig && ldconfig -p | grep libcuda'
	libcudadebugger.so.1 (libc6,x86-64) => /nix/store/avgfkx6cww5skkmamnapqjbjzqlr2jk7-nvidia-x11-565.77-6.6.67/lib/libcudadebugger.so.1
	libcuda.so.1 (libc6,x86-64) => /nix/store/avgfkx6cww5skkmamnapqjbjzqlr2jk7-nvidia-x11-565.77-6.6.67/lib/libcuda.so.1
	libcuda.so (libc6,x86-64) => /nix/store/avgfkx6cww5skkmamnapqjbjzqlr2jk7-nvidia-x11-565.77-6.6.67/lib/libcuda.so
```

I don't know if this will be an issue for projects like escriptorium though.

WIP PR for bumping nvidia-container-toolkit: https://github.com/NixOS/nixpkgs/pull/367769
