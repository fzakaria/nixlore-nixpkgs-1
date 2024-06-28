From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 28 Jun 2024 01:37:52 +0000
Message-ID: <289108.rc1658009451@nixpkgs.nixlore.dev>
In-Reply-To: <289108.patch.30a7446a159f@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev> <289108.patch.30a7446a159f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#discussion_r1658009451
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -1,50 +1,182 @@
> [...]
> +
> +  appleGpuLibs = { buildInputs = metalFrameworks; };
> +
> +  runtimeLibs = lib.optionals rocmIsEnabled [
> +    rocmPackages.rocm-smi
> +  ] ++ lib.optionals cudaIsEnabled [
> +    linuxPackages.nvidia_x11
> +  ];

Hi! Could you confirm if you used `linuxPackages.nvidia_x11` to link `libcuda.so`? If so, you probably want to remove this and add `autoAddDriverRunpath` to `nativeBuildInputs`: `${linuxPackages.nvidia_x11}/lib/libcuda.so` is tied to the kernel module and will not work on the user's machine unless they happen to deploy exactly the same `linuxPackages` version
