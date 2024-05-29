From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoolerControl v1.2.2: daemon does not detect the nvidia proprietary drivers.
Date: Wed, 29 May 2024 11:18:26 +0000
Message-ID: <315594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315594
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CoolerControl does not detect Nvidia GPU when enabled via options

### Steps To Reproduce
Steps to reproduce the behavior:
1. Nvidia GPU with proprietary drivers (version 555, but might not matter)
2. `programs.coolercontrol.enable = true;`
3. `programs.coolercontrol.nvidiaSupport = true;`
4. `journalctl -u coolercontrold` spits out error about missing `nvidia-smi` and `nvidia-settings`

### Expected behavior
CoolerControl to detect Nvidia GPU

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/1759390/372f28f0-4ece-4eb9-b823-9797c42d5238)

### Additional context
Logging output:

```console
May 22 21:27:04 cortex coolercontrold[143375]: Logging Level: INFO
May 22 21:27:04 cortex coolercontrold[143375]: Initializing...
May 22 21:27:04 cortex coolercontrold[143375]: Configuration file check successful
May 22 21:27:07 cortex coolercontrold[143375]: Communication established with Liqctld.
May 22 21:27:07 cortex coolercontrold[143375]: Initialized Liquidctl Devices: ["Corsair Lighting Node Pro"]
May 22 21:27:07 cortex coolercontrold[143375]: Initialized CPU Devices: ["Intel(R) Core(TM) i7-8700K CPU @ 3.70GHz"]
May 22 21:27:07 cortex coolercontrold[143375]: Error communicating with nvidia-smi. If you have a Nvidia card with proprietary drivers, nvidia-smi and nvidia-settings are required.
```

---

If I manually stop the systemd process and start `sudo coolercontrold` it detects the requested binaries correctly, which makes me think that the coolercontrold binary just doesn't search the correct paths.

### Notify maintainers

@codifryed @OPNA2608

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240526.e2dd4e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(vilsol): `""`
 - channels(root): `"nixos-23.11, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/62ca8xfz3n92p57sdds15r4s07kyls6i-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315594
