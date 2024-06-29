From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 13:42:39 +0000
Message-ID: <280482.rc1659827180@nixpkgs.nixlore.dev>
In-Reply-To: <280482.rc1659819833@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.rc1659819833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659827180
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -1,5 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, openssl, nss, nspr, libkrb5, gmp, zlib, libpcap, re2
> -, gcc, python3Packages, perl, perlPackages, makeWrapper, }:
> +, gcc, python3Packages, perl, perlPackages, opencl-headers, ocl-icd, substituteAll, makeWrapper

> Can default to true, if this does not modify default behaviour. Non-opencl usage should work fine.

Yes, it doesn't modify the default behavior. You have to explicitly request the OpenCL versions of algorithms. Reference: https://github.com/openwall/john/blob/6be5461b67951290f707021b93b34ea4168fa9e2/doc/README-OPENCL#L93-L94

> Please also confirm if it works normally as it is, (ie, without the OpenCL drivers exposed in `run/opengl-drivers` by using `hardware.graphics` option or some sort)

Yes, it works as expected. Non-OpenCL functionality works as before. Requesting OpenCL functionality (e.g. with `--list=opencl-devices`) results in an error:

```
Error: No OpenCL-capable platforms were detected by the installed OpenCL driver.
Error: No OpenCL-capable devices were detected by the installed OpenCL driver.
```

(I tested without `OCL_ICD_VENDORS` on a non-NixOS machine.)
