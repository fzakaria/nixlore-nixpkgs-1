From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cdi.dynamic.nvidia: expose driverLink
Date: Tue, 27 Feb 2024 21:00:33 +0000
Message-ID: <291828.c1967580258@nixpkgs.nixlore.dev>
In-Reply-To: <291828@nixpkgs.nixlore.dev>
References: <291828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291828#issuecomment-1967580258
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this PR, I got the following error:

```
$ sudo nixos-rebuild --flake '.#hulk' switch
warning: Git tree '/home/ereslibre/projects/homelab' is dirty
building the system configuration...
warning: Git tree '/home/ereslibre/projects/homelab' is dirty
activating the configuration...
setting up /etc...
reloading user units for ereslibre...
restarting sysinit-reactivation.target
warning: the following units failed: nvidia-control-devices.service

× nvidia-control-devices.service
     Loaded: loaded (/etc/systemd/system/nvidia-control-devices.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Tue 2024-02-27 21:59:17 CET; 227ms ago
   Duration: 10ms
    Process: 118225 ExecStart=/nix/store/jvd8kqg786b06vp8rsmv8fhaa24d6y0a-nvidia-x11-550.54.14-6.6.18-bin/bin/nvidia-smi (code=exited, status=18)
   Main PID: 118225 (code=exited, status=18)
         IP: 0B in, 0B out
        CPU: 10ms

Feb 27 21:59:17 hulk systemd[1]: Started nvidia-control-devices.service.
Feb 27 21:59:17 hulk nvidia-smi[118225]: Failed to initialize NVML: Driver/library version mismatch
Feb 27 21:59:17 hulk nvidia-smi[118225]: NVML library version: 550.54
Feb 27 21:59:17 hulk systemd[1]: nvidia-control-devices.service: Main process exited, code=exited, status=18/n/a
Feb 27 21:59:17 hulk systemd[1]: nvidia-control-devices.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```
