From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peakperf: init at 1.17-unstable-2024-10-07
Date: Mon, 23 Dec 2024 03:04:12 +0000
Message-ID: <366989.rc1895188864@nixpkgs.nixlore.dev>
In-Reply-To: <366989.patch.33b717475894@nixpkgs.nixlore.dev>
References: <366989@nixpkgs.nixlore.dev> <366989.patch.33b717475894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366989#discussion_r1895188864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peakperf/package.nix b/pkgs/by-name/pe/peakperf/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  buildInputs = lib.optionals enableCuda [
> +    cudaPackages.cuda_cudart
> +    cudaPackages.cuda_nvml_dev
> +  ];
> +
> +  postInstall = ''
> +    installManPage ${finalAttrs.src}/peakperf.1

```suggestion
    installManPage ./peakperf.1
```
