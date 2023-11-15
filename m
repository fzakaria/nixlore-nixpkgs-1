From: "chadcatlett" <chadcatlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager: SPICE console no longer works
Date: Wed, 15 Nov 2023 02:35:51 +0000
Message-ID: <267579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267579
X-GitHub-Login: chadcatlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Creating a VM using virt-manager results in SPICE console failures when trying to connect to the VM's video output.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a Linux VM, I used generic2022 as the OS
2. Everything else default presented by virt-manager
3. Start VM

### Expected behavior
The resulting VM window should show the video output of the VM.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/108175/f9736653-4ab6-454c-9ebf-a771cac361bf)

### Additional context
I see this in the python logger output:
```
[Tue, 14 Nov 2023 20:23:49 virt-manager 9927] DEBUG (console:721) Starting connect process for proto=spice trans= connhost=127.0.0.1 connuser= connport= gaddr=127.0.0.1 gport=5900 gtlsport=None gsocket=None
[Tue, 14 Nov 2023 20:23:49 virt-manager 9927] ERROR (console:737) Error connecting to graphical console
Traceback (most recent call last):
  File "/nix/store/pcfl874r5b6l1wasqd7hd5jiifnmmp2p-virt-manager-4.1.0/share/virt-manager/virtManager/details/console.py", line 727, in _init_viewer
    raise RuntimeError(
RuntimeError: Error opening SPICE console: Typelib file for namespace 'GstBase', version '1.0' not found
```
### Notify maintainers
@qknight @offline @fpletz @globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11, NixOS, 23.11 (Tapir), 23.11.20231112.e44462d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(c): `""`
 - nixpkgs: `/nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267579
