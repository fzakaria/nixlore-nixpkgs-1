From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos - ollama - NVIDIA GeForce RTX 3060 Cuda not working
Date: Wed, 31 Jul 2024 02:36:18 +0000
Message-ID: <326913.c2259525958@nixpkgs.nixlore.dev>
In-Reply-To: <326913@nixpkgs.nixlore.dev>
References: <326913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326913#issuecomment-2259525958
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @asosnovsky 
> 
> @abysssol 
> 
> I have a RTX 3060 aswell and Ollama isn't using my GPU but it is being detected!
> 
> I don't have any other GPU's and the iGPU of my CPU (Intel i5-12600) is disabled in the BIOS.
> 
> 
> 
> My config:
> 
> ```nix
> 
>     ollama = {
> 
>       enable = true;
> 
>       acceleration = "cuda";
> 
>       environmentVariables = {
> 
>         OLLAMA_LLM_LIBRARY = "cuda";
> 
>         LD_LIBRARY_PATH = "run/opengl-driver/lib";
> 
>       };
> 
>     };
> 
> ```
> 
> 
> 
> I am getting the same 100% CPU log from Ollama as at the top of this issue, 
> 
> 
> 
> Journalctl logs:
> 
> ```
> 
> Jul 10 09:43:05 nixos ollama[1989]: time=2024-07-10T09:43:05.270+10:00 level=INFO source=routes.go:1111 msg="Listening on 127.0.0.1:11434 (version 0.1.47)"
> 
> Jul 10 09:43:05 nixos ollama[1989]: time=2024-07-10T09:43:05.271+10:00 level=INFO source=payload.go:30 msg="extracting embedded files" dir=/tmp/ollama3450513807/runners
> 
> Jul 10 09:43:09 nixos ollama[1989]: time=2024-07-10T09:43:09.081+10:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cuda_v12 cpu cpu_avx cpu_avx2]"
> 
> Jul 10 09:43:09 nixos ollama[1989]: time=2024-07-10T09:43:09.148+10:00 level=INFO source=types.go:98 msg="inference compute" id=GPU-6814f4a1-a623-257e-fdcf-1da7dbff1e59 library=cuda compute=8.6 driver=12.2 name="NVIDIA GeForce RTX 3060" total="11.8 GiB" available="11.6 GiB"
> 
> ```


Honestly after I did another nix flake update about a week ago, this stopped working for me again. I think because ollama is still niche, it could be that the developer working on this has not had the proper time to support it well. I manage to get this working properly by doing a pass through with nvidia to docker (which is more widely used and supported) and then spinning up ollama with an official docker image.

See my container config https://github.com/asosnovsky/nixos-setup/blob/753f21b3fe95b5d0259c37a5186900fd19bfa5c1/hosts/hl-bigbox1.nix#L18

And docket nvidia pass through https://github.com/asosnovsky/nixos-setup/blob/753f21b3fe95b5d0259c37a5186900fd19bfa5c1/hosts/hl-bigbox1.nix#L6
