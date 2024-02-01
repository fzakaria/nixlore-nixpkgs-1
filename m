From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jaxlib-bin: use correct cuda releases
Date: Thu, 01 Feb 2024 00:09:52 +0000
Message-ID: <285037.rc1473639533@nixpkgs.nixlore.dev>
In-Reply-To: <285037.rc1471756169@nixpkgs.nixlore.dev>
References: <285037@nixpkgs.nixlore.dev> <285037.rc1471756169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285037#discussion_r1473639533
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

I am currently using the `broken` approach, should I change it back?
