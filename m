From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Mon, 14 Apr 2025 08:51:25 +0000
Message-ID: <397065.c2800928459@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2800928459
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yellowhat in order to test with the new PR I opened, since you are using flakes, you can update your `nixpkgs` input to use:

```
{
  description = "Home lab";

  inputs = {
    nixpkgs.url = "github:ereslibre/nixpkgs/bump-nvidia-container-toolkit";
  };

  ...
}
```

And then switching to this new configuration as normal.

Before, or after changing the input, you can also check what is the exact command the CDI generator is running as follows:

- Find out the path to the nvidia-cdi-generator script:

```
❯ systemctl cat nvidia-container-toolkit-cdi-generator.service | grep ExecStart
ExecStart=/nix/store/flkzr0ap19pa4pf91q06ww76bbg7xnc6-nvidia-cdi-generator/bin/nvidia-cdi-generator
```

- Find out the library search path provided to nvidia-ctk:

```
❯ grep library-search-path  /nix/store/flkzr0ap19pa4pf91q06ww76bbg7xnc6-nvidia-cdi-generator/bin/nvidia-cdi-generator
    --library-search-path /nix/store/zr97fzrsvchlqqc2367rcfb0alcf5clm-nvidia-x11-570.133.07-6.12.23/lib \
```

- Check if libnvidia-ml is present there:

```
❯ find /nix/store/zr97fzrsvchlqqc2367rcfb0alcf5clm-nvidia-x11-570.133.07-6.12.23/lib -name 'libnvidia-ml*'
/nix/store/zr97fzrsvchlqqc2367rcfb0alcf5clm-nvidia-x11-570.133.07-6.12.23/lib/libnvidia-ml.so.1
/nix/store/zr97fzrsvchlqqc2367rcfb0alcf5clm-nvidia-x11-570.133.07-6.12.23/lib/libnvidia-ml.so.570.133.07
/nix/store/zr97fzrsvchlqqc2367rcfb0alcf5clm-nvidia-x11-570.133.07-6.12.23/lib/libnvidia-ml.so
```

You can also try to execute the command yourself to understand why nvidia-ctk is not able to generate the JSON file:

- Find out the exact command that the CDI generator is running:

```
❯ grep 'function cdiGenerate' -A 10 /nix/store/flkzr0ap19pa4pf91q06ww76bbg7xnc6-nvidia-cdi-generator/bin/nvidia-cdi-generator
function cdiGenerate {
  /nix/store/kkscw46l1fxgz66f9lk4qff7nqlkj451-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk cdi generate \
    --format json \
    --device-name-strategy index \
    --ldconfig-path /nix/store/nq61v7a601gjndijq5nndprkzpwz4q9g-glibc-2.40-66-bin/bin/ldconfig \
    --library-search-path /nix/store/zr97fzrsvchlqqc2367rcfb0alcf5clm-nvidia-x11-570.133.07-6.12.23/lib \
    --nvidia-ctk-path /nix/store/kkscw46l1fxgz66f9lk4qff7nqlkj451-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk
}

function additionalMount {
  local hostPath="$1"
```


- Run it yourself, with the same arguments or different ones to test different things:

```
❯ /nix/store/kkscw46l1fxgz66f9lk4qff7nqlkj451-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk cdi generate \
    --format json \
    --device-name-strategy index \
    --ldconfig-path /nix/store/nq61v7a601gjndijq5nndprkzpwz4q9g-glibc-2.40-66-bin/bin/ldconfig \
    --library-search-path /nix/store/zr97fzrsvchlqqc2367rcfb0alcf5clm-nvidia-x11-570.133.07-6.12.23/lib \
    --nvidia-ctk-path /nix/store/kkscw46l1fxgz66f9lk4qff7nqlkj451-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk
INFO[0000] Auto-detected mode as "nvml"
INFO[0000] Selecting /dev/nvidia1 as /dev/nvidia1
... snip ...
```
