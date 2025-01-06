From: "Interpause" <Interpause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker `--gpus all` hangs due to segfault in ibnvidia-container.so while `--device nvidia.com/gpu=all` is fine?
Date: Mon, 06 Jan 2025 19:15:48 +0000
Message-ID: <371527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371527
X-GitHub-Login: Interpause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Many Docker Compose apps, like Immich, still use `driver: nvidia` (Nvidia runtime) rather than `driver: cdi`. Most problematic however is Kasm Workspaces which is completely broken by `--gpus all` not working. The Kasm Agent fails to start because it tries to run `nvidia-smi` via a temporary `kasm_gpu_helper` image using `--gpus all` (the nvidia runtime) rather than CDI. Patching the Kasm Agent image is difficult as using a compiled binary to directly communicate with the Docker daemon to create the helper. Unfortunately, while the Kasm Agent does fallback to no GPU if nvidia-smi isn't found, the indefinite hang instead causes the Agent to get stuck in an unhealthy loop, prevent Kasm from creating any sessions at all.

In my nixos config, I have enabled both `hardware.nvidia-container-toolkit.enable = true;` and `virtualisation.docker.enableNvidia = true;`. I have tried toggling both and rolling back the kernel to 6.6 in an attempt to get `--gpus all` working again but to no avail. The segfault is added down below.

As a side note, `virtualisation.docker.enableNvidia` probably shouldn't be phrased as deprecated for as long as `--gpus all` doesn't transparently use CDI yet.

## Steps To Reproduce

Steps to reproduce the behavior:

1. `docker run --rm -it --gpus all ubuntu:latest nvidia-smi`
2. Observe indefinite hang.
3. `journalctl --boot`

## Expected behavior

`--gpus all` should either use the nvidia runtime or transparently use the CDI runtime.

## Additional context
```txt
Jan 07 02:42:27 nixrobo systemd-coredump[47200]: [🡕] Process 47180 (.nvidia-contain) of user 0 dumped core.
                                                 
                                                 Module libkrb5support.so.0 without build-id.
                                                 Module libbz2.so.1 without build-id.
                                                 Module liblzma.so.5 without build-id.
                                                 Module libzstd.so.1 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libcom_err.so.3 without build-id.
                                                 Module libk5crypto.so.3 without build-id.
                                                 Module libkrb5.so.3 without build-id.
                                                 Module libgssapi_krb5.so.2 without build-id.
                                                 Module libseccomp.so.2 without build-id.
                                                 Module libtirpc.so.3 without build-id.
                                                 Module libcap.so.2 without build-id.
                                                 Module libnvidia-container.so.1 without build-id.
                                                 Module .nvidia-container-cli-wrapped without build-id.
                                                 Stack trace of thread 47180:
                                                 #0  0x00007f7eb1a8aa05 __vsnprintf_internal (libc.so.6 + 0x8aa05)
                                                 #1  0x00007f7eb1b28404 __snprintf_chk (libc.so.6 + 0x128404)
                                                 #2  0x00007f7eb1d47ee1 n/a (libnvidia-container.so.1 + 0xcee1)
                                                 #3  0x00007f7eb1d488ac nvc_driver_info_new (libnvidia-container.so.1 + 0xd8ac)
                                                 #4  0x0000564b29268cb3 n/a (.nvidia-container-cli-wrapped + 0x7cb3)
                                                 #5  0x0000564b292657ec n/a (.nvidia-container-cli-wrapped + 0x47ec)
                                                 #6  0x00007f7eb1a2a1fc __libc_start_call_main (libc.so.6 + 0x2a1fc)
                                                 #7  0x00007f7eb1a2a2b9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a2b9)
                                                 #8  0x0000564b29265b05 n/a (.nvidia-container-cli-wrapped + 0x4b05)
                                                 ELF object binary architecture: AMD x86-64
```
`docker info`:
```txt
Client:
 Version:    27.4.0
 Context:    default
 Debug Mode: false
 Plugins:
  buildx: Docker Buildx (Docker Inc.)
    Version:  v0.19.3
    Path:     /nix/store/f91j9299d003r86zyh7fyar93818a67g-docker-plugins/libexec/docker/cli-plugins/docker-buildx
  compose: Docker Compose (Docker Inc.)
    Version:  2.32.1
    Path:     /nix/store/f91j9299d003r86zyh7fyar93818a67g-docker-plugins/libexec/docker/cli-plugins/docker-compose

Server:
 Containers: 18
  Running: 1
  Paused: 0
  Stopped: 17
 Images: 23
 Server Version: 27.4.0
 Storage Driver: btrfs
  Btrfs: 
 Logging Driver: journald
 Cgroup Driver: systemd
 Cgroup Version: 2
 Plugins:
  Volume: local
  Network: bridge host ipvlan kasmweb/sidecar:1.1 macvlan null overlay
  Log: awslogs fluentd gcplogs gelf journald json-file local splunk syslog
 CDI spec directories:
  /etc/cdi
  /var/run/cdi
 Swarm: inactive
 Runtimes: io.containerd.runc.v2 nvidia runc
 Default Runtime: runc
 Init Binary: docker-init
 containerd version: refs/tags/v2.0.1
 runc version: 
 init version: 
 Security Options:
  seccomp
   Profile: builtin
  cgroupns
 Kernel Version: 6.12.8
 Operating System: NixOS 25.05 (Warbler)
 OSType: linux
 Architecture: x86_64
 CPUs: 32
 Total Memory: 62.72GiB
 Name: nixrobo
 ID: 59d73873-43cf-4846-8b93-294f187c8d2a
 Docker Root Dir: /var/lib/docker
 Debug Mode: false
 Experimental: false
 Insecure Registries:
  127.0.0.0/8
 Live Restore Enabled: true
```
`nvidia-smi`
```txt
Tue Jan  7 03:10:32 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 565.77                 Driver Version: 565.77         CUDA Version: 12.7     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4090        On  |   00000000:0E:00.0  On |                  Off |
|  0%   46C    P0             62W /  450W |     863MiB /  24564MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05beta733374.8f3e1f807051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@ereslibre

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371527
