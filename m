From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoolerControl v1.2.2: daemon does not detect the nvidia proprietary drivers.
Date: Wed, 29 May 2024 12:33:58 +0000
Message-ID: <315594.c2137305032@nixpkgs.nixlore.dev>
In-Reply-To: <315594@nixpkgs.nixlore.dev>
References: <315594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315594#issuecomment-2137305032
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the coolercontrold binary just doesn't search the correct paths

The tools should be on PATH if you check the generated service file.

```nix
    # Nvidia support
    (lib.mkIf cfg.nvidiaSupport {
      systemd.services.coolercontrold.path = with config.boot.kernelPackages; [
        nvidia_x11 # nvidia-smi
        nvidia_x11.settings # nvidia-settings
      ];
    })
```

And restarting the daemon would support that I think, since it shouldn't pick up any new paths from the env AFAIU.

> ```
> Error communicating with nvidia-smi. If you have a Nvidia card with proprietary drivers, nvidia-smi and nvidia-settings are required.
> No GPU devices detected
> ```

I'm pretty sure the second part of that message comes from `nvidia-smi` itself.

https://gitlab.com/coolercontrol/coolercontrol/-/blob/029cbe9a8a8bb26c0b8d4a9404a871e60a800e67/coolercontrold/src/repositories/gpu_repo.rs#L189-196
https://gitlab.com/coolercontrol/coolercontrol/-/blob/029cbe9a8a8bb26c0b8d4a9404a871e60a800e67/coolercontrold/src/repositories/utils.rs#L70-126

So `nvidia-smi` might not like whatever state your system is in whenever `coolercontrold` first launches?

I sadly don't have any nvidia system to test this with… I think if you try something like this you could delay the service startup to check if the above guess is correct?

```nix
systemd.services.coolercontrold.serviceConfig.ExecStartPre = "${lib.getExe' pkgs.coreutils "sleep"} 10";
```

(Or override the package with an overlay and patch it into the service that way if this doesn't work the way I think it does)
