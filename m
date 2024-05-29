From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoolerControl v1.2.2: daemon does not detect the nvidia proprietary drivers.
Date: Wed, 29 May 2024 13:07:21 +0000
Message-ID: <315594.c2137373782@nixpkgs.nixlore.dev>
In-Reply-To: <315594@nixpkgs.nixlore.dev>
References: <315594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315594#issuecomment-2137373782
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarting the service does not work, as that throws out the same identical error.

After adding that to my config, rebuilding and restarting the service, I get this output:
```console
● coolercontrold.service - CoolerControl Daemon
     Loaded: loaded (/etc/systemd/system/coolercontrold.service; enabled; preset: enabled)
    Drop-In: /nix/store/j0sjhvl62mhl4q2kaw445pzn4kj4f669-system-units/coolercontrold.service.d
             └─overrides.conf
     Active: active (running) since Wed 2024-05-29 15:55:06 EEST; 51s ago
    Process: 246351 ExecStartPre=/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/bin/sleep 10 (code=exited, status=0/SUCCESS)
   Main PID: 246614 (coolercontrold)
         IP: 0B in, 0B out
         IO: 0B read, 8.0K written
      Tasks: 18 (limit: 75809)
     Memory: 23.6M (peak: 25.0M)
        CPU: 348ms
     CGroup: /system.slice/coolercontrold.service
             └─246614 /nix/store/racw52cqg7llndjqgndj3mr14nd7njav-coolercontrold-1.2.2/bin/coolercontrold

May 29 15:55:18 cortex coolercontrold[246614]: Initialized CPU Devices: ["Intel(R) Core(TM) i7-8700K CPU @ 3.70GHz"]
May 29 15:55:18 cortex coolercontrold[246614]: Error communicating with nvidia-smi. If you have a Nvidia card with proprietary drivers, nvidia-smi and nvidia-settings are required.
May 29 15:55:18 cortex coolercontrold[246614]: No GPU Devices detected
May 29 15:55:18 cortex coolercontrold[246614]: Initialized GPU Devices: []
May 29 15:55:18 cortex coolercontrold[246614]: Error reading temperature value from: "/sys/class/hwmon/hwmon5"/temp1_input - No data available (os error 61)
May 29 15:55:18 cortex coolercontrold[246614]: Initialized Hwmon Devices: ["nvme1", "acpitz", "nvme0"]
May 29 15:55:18 cortex coolercontrold[246614]: Initialized Custom Sensors: []
May 29 15:55:18 cortex coolercontrold[246614]: Applying all saved device settings
May 29 15:55:18 cortex coolercontrold[246614]: API bound to IPv4 and IPv6 addresses: 127.0.0.1:11987, [::1]:11987
May 29 15:55:18 cortex coolercontrold[246614]: Daemon successfully initialized
```
which looks like sleep succeeded, but not sure how that would help so I did this instead:
```nix
systemd.services.coolercontrold.serviceConfig.ExecStartPre = "${lib.getExe' config.boot.kernelPackages.nvidia_x11_beta "nvidia-smi"} -L";
```

Which I either did wrong, but it seems to print the GPU fine?
```console
$ journalctl _SYSTEMD_INVOCATION_ID=`systemctl show -p InvocationID --value coolercontrold.service`
May 29 16:04:22 cortex nvidia-smi[340429]: GPU 0: NVIDIA GeForce RTX 2080 Ti (UUID: GPU-0bb60bf8-aed8-cafd-fbf1-bf60e4024959)
May 29 16:04:22 cortex coolercontrold[340431]: Logging Level: INFO
May 29 16:04:22 cortex coolercontrold[340431]: Initializing...
May 29 16:04:22 cortex coolercontrold[340431]: Configuration file check successful
May 29 16:04:33 cortex coolercontrold[340431]: Communication established with Liqctld.
May 29 16:04:34 cortex coolercontrold[340431]: Initialized Liquidctl Devices: ["Corsair Lighting Node Pro"]
May 29 16:04:34 cortex coolercontrold[340431]: Initialized CPU Devices: ["Intel(R) Core(TM) i7-8700K CPU @ 3.70GHz"]
May 29 16:04:34 cortex coolercontrold[340431]: Error communicating with nvidia-smi. If you have a Nvidia card with proprietary drivers, nvidia-smi and nvidia-settings are required.
May 29 16:04:34 cortex coolercontrold[340431]: No GPU Devices detected
May 29 16:04:34 cortex coolercontrold[340431]: Initialized GPU Devices: []
May 29 16:04:34 cortex coolercontrold[340431]: Error reading temperature value from: "/sys/class/hwmon/hwmon5"/temp1_input - No data available (os error 61)
May 29 16:04:34 cortex coolercontrold[340431]: Initialized Hwmon Devices: ["nvme0", "acpitz", "nvme1"]
May 29 16:04:34 cortex coolercontrold[340431]: Initialized Custom Sensors: []
May 29 16:04:34 cortex coolercontrold[340431]: Applying all saved device settings
May 29 16:04:34 cortex coolercontrold[340431]: API bound to IPv4 and IPv6 addresses: 127.0.0.1:11987, [::1]:11987
May 29 16:04:34 cortex coolercontrold[340431]: Daemon successfully initialized
```

But that made me realize one difference. I am on beta drivers, but as per your code block, you pull in the stable ones... Could that be the distinguishing factor? In which case, maybe it might be better if it pulled in the field `hardware.nvidia.package` rather than hardcode to stable drivers?
