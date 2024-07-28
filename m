From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Sun, 28 Jul 2024 14:57:21 +0000
Message-ID: <322400.c2254547051@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2254547051
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I was wondering why after enabling hardware.nvidia-container-toolkit.enable there's no nvidia-ckt in the path and only the latter of the following 2 work:

Enabling `hardware.nvidia-container-toolkit.enable` does not put `nvidia-ctk` in the PATH. It creates a systemd unit (`nvidia-container-toolkit-cdi-generator.service`) that calls to `nvidia-ctk cdi generate` and puts the result (after massagging the JSON) into `/var/run/cdi/nvidia-container-toolkit.json`.

With CDI, you don't specify the GPU's as you do with the runtime wrappers. So the second option with CDI is the correct one (`--device=nvidia.com/gpu=all`), not the first one (`--gpus all`).

With CDI also, there's no need for wrappers, so this:

```
    daemon.settings = {
        default-runtime = "nvidia";
        runtimes.nvidia.path = "${pkgs.nvidia-docker}/bin/nvidia-container-runtime";
        exec-opts = ["native.cgroupdriver=cgroupfs"];
    };
```

can go away entirely. CDI completely removes the need for runtime wrappers. However, I don't know about nomad. I would be willing to help in whatever is needed though.
