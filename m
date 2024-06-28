From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 28 Jun 2024 22:08:56 +0000
Message-ID: <289108.rc1659371162@nixpkgs.nixlore.dev>
In-Reply-To: <289108.rc1658009451@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev> <289108.rc1658009451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#discussion_r1659371162
X-GitHub-Login: abysssol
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

Thank you for letting me know about this. I created pr #323249, I hope you can review it and give further advice since I don't think I really know what I'm doing.
