From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jaxlib-bin: use correct cuda releases
Date: Tue, 30 Jan 2024 22:36:32 +0000
Message-ID: <285037.rc1472064724@nixpkgs.nixlore.dev>
In-Reply-To: <285037.rc1471756169@nixpkgs.nixlore.dev>
References: <285037@nixpkgs.nixlore.dev> <285037.rc1471756169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285037#discussion_r1472064724
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -146,15 +162,18 @@ buildPythonPackage {
>    inherit version;
>    format = "wheel";
>  
> -  disabled = !(pythonVersion == "3.9" || pythonVersion == "3.10" || pythonVersion == "3.11" || pythonVersion == "3.12");
> +  # Note that the prebuilt jaxlib binary requires specific version of CUDA to
> +  # work. The cuda12 jaxlib binaries only works with CUDA 12.2, and cuda11
> +  # jaxlib binaries only works with CUDA 11.8.
> +  disabled = !((cudaVersion == "11.8" && (pythonVersion == "3.9" || pythonVersion == "3.10" || pythonVersion == "3.11")) || (cudaVersion == "12.2" && (pythonVersion == "3.9" || pythonVersion == "3.10" || pythonVersion == "3.11" || pythonVersion == "3.12")));

Good point. I have updated the logic here following the suggestion. Now `broken` is used to report violation of package constraints.

One small thing is that I was not able to write `(gpuSrcs ? gpuSrcVersionString)` in the expression for `broken`, because it will evaluate to `false`. However, explicitly writing `cuda${cudaVersion}-${pythonVersion}` there seems to work.
