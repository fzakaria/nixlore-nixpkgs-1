From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jaxlib-bin: use correct cuda releases
Date: Tue, 30 Jan 2024 18:31:00 +0000
Message-ID: <285037.rc1471756169@nixpkgs.nixlore.dev>
In-Reply-To: <285037.patch.56cb3db6bab7@nixpkgs.nixlore.dev>
References: <285037@nixpkgs.nixlore.dev> <285037.patch.56cb3db6bab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285037#discussion_r1471756169
X-GitHub-Login: samuela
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

We should prob use `meta.broken` here instead of `disabled`. No idea why, but I've only ever seen `disabled` used for python version constraints and `meta.broken` used for other package constraints.

I also propose that we deduplicate the logic here: How about something like
```
gpuSrcs = {
  "cuda11.8-py3.9" = ...
  "cuda11.8-py3.10" = ...
  ...
};
gpuVersionString = "cuda{cudaVersion}-py{pythonVersion}";

meta.broken = !(gpuSrcs ? gpuVersionString);
```
? That way we don't duplicate the logic of what (cuda, python) versions are supported across both `gpuSrcs` and the boolean expression. Some care may be required to handle the case when `cudaPackagesGoogle = null`, and so forth.
