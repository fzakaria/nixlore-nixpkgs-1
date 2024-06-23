From: "jl1990" <jl1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Sun, 23 Jun 2024 00:10:02 +0000
Message-ID: <293857.c2184258915@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2184258915
X-GitHub-Login: jl1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jl1990 I'm facing quite similar issue with quite similar config. What's your output of this?
> 
> ```
> $ journalctl -b | grep nvidia
> Jun 22 14:47:56 barley nvidia-cdi-generator[958]: time="2024-06-22T14:47:56+02:00" level=info msg="Auto-detected mode as \"nvml\""
> Jun 22 14:47:56 barley nvidia-cdi-generator[958]: time="2024-06-22T14:47:56+02:00" level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND"
> Jun 22 14:48:54 barley nvidia-powerd[5421]: nvidia-powerd version:1.0(build 1)
> Jun 22 14:48:54 barley nvidia-powerd[5421]: Error open pid file 13
> ```

Result is quite large, I uploaded it to pastebin: https://pastebin.com/4fNeETeR

> @jl1990 also depending on your version of nixpkgs your error could be fixed by [#305312 (comment)](https://github.com/NixOS/nixpkgs/issues/305312#issuecomment-2072995801)

Thanks for the help, I still get the same result after including CDI with nixos unstable branch.

edit: Running with sudo (and full nix store path worked)

```
➜  mysystem git:(main) ✗ sudo /nix/store/5r352v296svf9phfad6ga6qxn7m5kbmg-docker-25.0.5/bin/docker run --device=nvidia.com/gpu=all --rm ubuntu:latest nvidia-smi
Sun Jun 23 00:23:23 2024
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 555.52.04              Driver Version: 555.52.04      CUDA Version: 12.5     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 2080 Ti     Off |   00000000:01:00.0  On |                  N/A |
| 40%   37C    P8             11W /  260W |    3182MiB /  11264MiB |      6%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
+-----------------------------------------------------------------------------------------+
```

> @jl1990 @ahirner Please use NixOS Discourse or Matrix for support and questions. @teto @ereslibre We need to figure out if upstream ever actually intended to deploy their wrapper as `$prefix/bin/docker`. AFAIU this "issue" might actually be the correct behaviour.

I only tried to provide feedback about the solutions that were suggested here (as they didn't work in my case).
Although I am not a docker/nvidia expert, It also sounds weird to me that expected behaviour is overwriting docker binary in the machine.

This [link](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html#configuring-docker) for example shows that nvidia container toolkit should modify `/etc/docker/daemon.json` file on the host so docker can use the nvidia container runtime

And [this one](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/sample-workload.html#running-a-sample-workload-with-docker) shows the expected behaviour and how docker commands should be executed...

If this binary overwrite was intentional, the binary that is replacing the docker binary should be able to process the same parameters, but it does not... it complains about not understanding the "run" parameter:

`No help topic for 'run'`
