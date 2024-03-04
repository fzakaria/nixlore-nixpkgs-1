From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cdi.dynamic.nvidia: expose driverLink
Date: Mon, 04 Mar 2024 15:51:26 +0000
Message-ID: <291828.rc1511385650@nixpkgs.nixlore.dev>
In-Reply-To: <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
References: <291828@nixpkgs.nixlore.dev> <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291828#discussion_r1511385650
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix

```
❯ systemctl status nvidia-container-toolkit-cdi-generator.service
● nvidia-container-toolkit-cdi-generator.service - Container Device Interface (CDI) for Nvidia generator
     Loaded: loaded (/etc/systemd/system/nvidia-container-toolkit-cdi-generator.service; enabled; preset: enabled)
     Active: active (exited) since Mon 2024-03-04 14:09:46 UTC; 1h 40min ago
   Main PID: 3304726 (code=exited, status=0/SUCCESS)
        CPU: 39ms

Mar 04 14:09:46 cs-338 systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
Mar 04 14:09:46 cs-338 nvidia-cdi-generator[3304742]: time="2024-03-04T14:09:46Z" level=info msg="Auto-detected mode as \"nvml\""
Mar 04 14:09:46 cs-338 nvidia-cdi-generator[3304742]: time="2024-03-04T14:09:46Z" level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIB_RM_VERSION_MISMATCH"
Mar 04 14:09:46 cs-338 systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.
```

Doesn't correctly report the exit status (should have reported as failing)
