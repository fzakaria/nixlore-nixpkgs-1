From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Fri, 30 May 2025 12:11:16 +0000
Message-ID: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When running distrobox with podman backend, after having enabled nvidia container toolkit and sudo nvidia-ctk cdi generate --output=/etc/cdi/nvidia.yaml, and trying to enter a created distrobox with --additional-flags "--device nvidia.com/gpu=all security-opt=label=disable", distrobox will reliably throw this error:

`Error: OCI runtime error: unable to start container "320c592ee36f8589490f69d2251bd5c95ea81b3c2232ff6521d6dc7488dc2707": crun: error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)
{"msg":"error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)","level":"error","time":"2025-05-30T11:55:56.298260Z"}`

Attempting to run distrobox with docker backend results in distrobox also refusing to start the container, but it instead complains about not being able to overwrite files in /var/lib/docker as they are read-only on Nix OS.

A command with an independently pulled image using either backend on their own works if only run for a single command, i.e.:
`podman run --rm --device nvidia.com/gpu=all quay.io/toolbx-images/rockylinux-toolbox:9 nvidia-smi
Fri May 30 11:44:41 2025
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 570.153.02             Driver Version: 570.153.02     CUDA Version: 12.8     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4060 ...    Off |   00000000:01:00.0  On |                  N/A |
| N/A   53C    P5              8W /   80W |    1232MiB /   8188MiB |     57%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
`
However, trying to start the container so that one can enter it via i.e. "podman exec -it..." throws this error:
`podman start 320c592ee36f
Error: OCI runtime error: unable to start container "320c592ee36f8589490f69d2251bd5c95ea81b3c2232ff6521d6dc7488dc2707": crun: error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)
{"msg":"error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)","level":"error","time":"2025-05-30T12:00:52.899666Z"}`


### Steps to reproduce

1. Have a Nvidia GPU (edited to remove recent, I'm unsure because I only have a recent one) 
2. Enable nvidia container toolkit with "hardware.nvidia-container-toolkit.enable = true;" in a used nixos config file or enabled nixos module
3. Run sudo nvidia-ctk cdi generate --output=/etc/cdi/nvidia.yaml or sudo nvidia-ctk cdi generate (confirmed both attempts separeted by a complete rebuild thru disabling, sudo nix-collect-garbage -d then re-enabling)
4. Pull a podman (or docker) container with a linux environment and attempt to start it with the "--additional-flags nvidia.com/gpu=all" flag, or the variant mentioned in bug description, or attempt to create a distrobox with the aforementioned flag and attempt to enter it
5. Podman or Docker or Distrobox will now fail for anything except running single commands when trying to utilise nvidia container toolkit.

### Expected behaviour

Distrobox, podman and docker  can start the container normally and the container can be entered "podman start... podman exec -it..." "distrobox enter..."

### Screenshots

![Image](https://github.com/user-attachments/assets/8aedf0f2-8cd9-4582-a6b2-6c483808bf6d)

### Relevant log output

```console
podman start 320c592ee36f
Error: OCI runtime error: unable to start container "320c592ee36f8589490f69d2251bd5c95ea81b3c2232ff6521d6dc7488dc2707": crun: error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)
{"msg":"error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)","level":"error","time":"2025-05-30T12:00:52.899666Z"}
```

### Additional context

 hyfetch
                                               ryann@vyasapura
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             ---------------
          ▜███▙       ▜███▙  ▟███▛             OS: NixOS 25.11 (Xantusia) x86_64
           ▜███▙       ▜███▙▟███▛              Host: Katana 15 B13VFK (REV:1.0)
            ▜███▙       ▜██████▛               Kernel: Linux 6.14.8
     ▟█████████████████▙ ▜████▛     ▟▙         Uptime: 1 hour, 5 mins
    ▟███████████████████▙ ▜███▙    ▟██▙        Packages: 1872 (nix-system), 64 (flatpak-user)
           ▄▄▄▄▖           ▜███▙  ▟███▛        Shell: fish 4.0.2
          ▟███▛             ▜██▛ ▟███▛         Display (CMN154C): 2560x1440 @ 165 Hz (as 1706x960) in 16" [Built-in]
         ▟███▛               ▜▛ ▟███▛          DE: KDE Plasma
▟███████████▛                  ▟██████████▙    WM: KWin (Wayland)
▜██████████▛                  ▟███████████▛    WM Theme: Breeze
      ▟███▛ ▟▙               ▟███▛             Theme: Breeze (Dark) [Qt], Breeze-Dark [GTK2], Breeze [GTK3/4]
     ▟███▛ ▟██▙             ▟███▛              Icons: Tela-purple-dark [Qt], Tela-purple-dark [GTK2/3/4]
    ▟███▛  ▜███▙           ▝▀▀▀▀               Font: Noto Sans (10pt) [Qt], Noto Sans (10pt) [GTK2/3/4]
    ▜██▛    ▜███▙ ▜██████████████████▛         Cursor: breeze (24px)
     ▜▛     ▟████▙ ▜████████████████▛          Terminal: WezTerm 0-unstable-2025-05-18
           ▟██████▙       ▜███▙                Terminal Font: Courier Prime
          ▟███▛▜███▙       ▜███▙               CPU: 13th Gen Intel(R) Core(TM) i7-13620H (16) @ 4.90 GHz
         ▟███▛  ▜███▙       ▜███▙              GPU 1: NVIDIA GeForce RTX 4060 Max-Q / Mobile [Discrete]
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘              GPU 2: Intel UHD Graphics @ 1.50 GHz [Integrated]
                                               Memory: 6.10 GiB / 15.33 GiB (40%)
                                               Swap: Disabled
                                               Disk (/): 486.58 GiB / 650.18 GiB (75%) - btrfs
                                               Local IP (wlo1): 192.168.1.5/24
                                               Battery (BIF0_9): 60% [AC Connected]
                                               Locale: en_SG.UTF-8




### System metadata

nix-shell -p nix-info --run "nix-info -m"
these 9 paths will be fetched (0.81 MiB download, 12.12 MiB unpacked):
  /nix/store/hhfm5fkvb1alg1np5a69m2qlcjqhr062-binutils-wrapper-2.44
  /nix/store/p9k7bd23v5yvmap9594f9x7hpvacdh32-expand-response-params
  /nix/store/imhzyxqr7swq08ip81az5kfa07r07kg0-file-5.46
  /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322
  /nix/store/rzdjxxf4jkv3qdsjxkg54fxbma5zr05k-gnu-config-2024-01-01
  /nix/store/kv10h4pidkmx8cjs2sw2pi9rlcnighbc-gnumake-4.4.1
  /nix/store/2jc1jmzis19adawjwhl8qhdvh7vlbk0q-patchelf-0.15.0
  /nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux
  /nix/store/lmc7x75jvrca79fc2r2j1frmklzvh04h-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/p9k7bd23v5yvmap9594f9x7hpvacdh32-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/rzdjxxf4jkv3qdsjxkg54fxbma5zr05k-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/imhzyxqr7swq08ip81az5kfa07r07kg0-file-5.46' from 'https://cache.nixos.org'...
copying path '/nix/store/kv10h4pidkmx8cjs2sw2pi9rlcnighbc-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2jc1jmzis19adawjwhl8qhdvh7vlbk0q-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lmc7x75jvrca79fc2r2j1frmklzvh04h-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/hhfm5fkvb1alg1np5a69m2qlcjqhr062-binutils-wrapper-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322' from 'https://cache.nixos.org'...
copying path '/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250527.4faa5f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/7z0c39jdpwfp86vbibi8q2l0pa22y77s-source`

### Notify maintainers

@cpcloud @christoph-heiss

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412324
