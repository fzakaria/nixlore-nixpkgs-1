From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Sat, 21 Dec 2024 18:13:04 +0000
Message-ID: <366109.c2558192450@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-2558192450
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `virtualization.docker.enableNvidia = false`, and `/var/run/cdi/nvidia-container-toolkit.json` exists.

I believe we can observe the problem without escriptorium thus:

```
$ grep libcuda.so /var/run/cdi/nvidia-container-toolkit.json
        "hostPath": "/nix/store/mvl6kwi86n35pqf601raka1ncp3zkdgy-nvidia-x11-565.77-6.6.64/lib/libcuda.so.565.77",
        "containerPath": "/nix/store/mvl6kwi86n35pqf601raka1ncp3zkdgy-nvidia-x11-565.77-6.6.64/lib/libcuda.so.565.77",

$ ls -l /nix/store/mvl6kwi86n35pqf601raka1ncp3zkdgy-nvidia-x11-565.77-6.6.64/lib/ |grep libcuda.so
lrwxrwxrwx 1 root root       12 Jan  1  1970 libcuda.so -> libcuda.so.1
lrwxrwxrwx 1 root root       17 Jan  1  1970 libcuda.so.1 -> libcuda.so.565.77
-r-xr-xr-x 1 root root 49572768 Jan  1  1970 libcuda.so.565.77

$ docker run --rm -it --device=nvidia.com/gpu=all ubuntu:latest ls -l /nix/store/mvl6kwi86n35pqf601raka1ncp3zkdgy-nvidia-x11-565.77-6.6.64/lib/ |grep libcuda.so
lrwxrwxrwx 1 root root       17 Dec 21 18:09 libcuda.so.1 -> libcuda.so.565.77
-r-xr-xr-x 1 root root 49572768 Jan  1  1970 libcuda.so.565.77
```

That is, the container does not have the `libcuda.so` symlink unlike the host—except in `/usr/local/nvidia/lib` where the CDI places the entire `/nix/store/...-nvidia-x11-565.77-6.6.64/lib` directory, but that directory is not in ld.so search path unlike the store directory.
