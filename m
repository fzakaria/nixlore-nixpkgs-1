From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker containers can't access Nvidia GPUs without virtualisation.docker.enableNvidia even though the option is deprecated
Date: Sun, 08 Sep 2024 14:46:21 +0000
Message-ID: <340386.c2336713456@nixpkgs.nixlore.dev>
In-Reply-To: <340386@nixpkgs.nixlore.dev>
References: <340386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340386#issuecomment-2336713456
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that makes sense. To summarize, there are two methods of accessing
Nvidia GPUs inside Docker containers, `--gpus`, which is older and Nvidia
specific and `--device`, which is newer and lets you access anything that
implements the CDI spec, including Nvidia GPUs.
`virtualisation.docker.enableNvidia` turns on the former and
`hardware.nvidia-container-toolkit` makes the GPUs accessible as CDI
devices. And if you're using `podman` then `--gpus` will use the CDI
interface if `hardware.nvidia-container-toolkit` is turned on.

If that sounds right we successfully communicated :)

On Sun, Sep 8, 2024 at 6:22 AM Rafael Fernández López <
***@***.***> wrote:

> Hello @enolan <https://github.com/enolan>,
>
> Thank you for your report. You can have both options enabled,
> virtualisation.docker.enableNvidia and hardware.nvidia-container-toolkit
> as you mention.
>
> We are going to improve the manual with the documentation on this so it's
> more clear. We still have to work on this; deprecated might be too strong
> of a word, and maybe we should CDI is recommended rather than
> virtualisation.docker.enableNvidia is deprecated.
>
>    - When you set virtualisation.docker.enableNvidia, you can access the
>    GPU's through the
>    Nvidia runtime wrapper, like:
>
> # Argument is --gpus
> $ docker run --rm -it --gpus all ubuntu:latest nvidia-smi -L
> GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
> GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
>
> You can choose specific GPU's:
>
> # Argument is --gpus
> $ docker run --rm -it --gpus '"device=0,1"' ubuntu:latest nvidia-smi -L
> GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
> GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
>
>
>    - When you use hardware.nvidia-container-toolkit, you can access the
>    GPU's through the CDI mechanism, like this:
>
> # Argument is --device
> $ docker run --rm -it --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi -L
> GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
> GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
>
> # Argument is --device
> $ podman run --rm --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi -L
> GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
> GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
>
> You can choose specific GPU's:
>
> # Argument is --device (can be repeated)
> $ docker run --rm -it --device=nvidia.com/gpu=0 --device=nvidia.com/gpu=1 ubuntu:latest nvidia-smi -L
> GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
> GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
>
> # Argument is --device (can be repeated)
> ❯ podman run --rm -it --device=nvidia.com/gpu=0 --device=nvidia.com/gpu=1 ubuntu:latest nvidia-smi -L
> GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
> GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
>
> As an extra, Podman (despite not having virtualisation.podman.enableNvidia
> set), also supports mapping the --gpus option to CDI out of the box, so
> that this works too:
>
> $ podman run --rm -it --gpus=all ubuntu:latest nvidia-smi -L
> GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
> GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
>
> We have to improve the manual to include all this information. Please, let
> us know if something is not clear enough with this explanation!
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/340386#issuecomment-2336630120>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAPATOJIJHLRFVMJ6AOGQLZVQQMZAVCNFSM6AAAAABN2LLVXWVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDGMZWGYZTAMJSGA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
