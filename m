From: "UntouchedWagons" <UntouchedWagons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Thu, 07 May 2026 21:27:14 +0000
Message-ID: <288037.c4401306177@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-4401306177
X-GitHub-Login: UntouchedWagons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi all, I was also struggling with this issue. In the end, what worked for me was this:
> 
>     * Use what [@bglgwyng](https://github.com/bglgwyng) suggested above and then combine it with the official [NVIDIA/k8s-device-plugin](https://github.com/NVIDIA/k8s-device-plugin).
> 
>     * To avoid `hardware.nvidia-container-toolkit.enable = true;` creating CDI GPU identifiers that are not compatible with the official device plugin, we can set: `hardware.nvidia-container-toolkit.extraArgs = [ "--device-name-strategy=uuid" ];`
> 
> 
> With this there is no need to use the `generic-cdi-plugin`

Yes this worked for me. I had installed Node Feature Discovery beforehand and while installing the k8s-device-plugin helm chart I used this values.yaml: https://github.com/UntouchedWagons/K3S-NVidia/blob/main/values.yaml

I then applied [nvidia-smi.yaml](https://github.com/UntouchedWagons/K3S-NVidia/blob/main/nvidia-smi.yaml) and it just worked.
