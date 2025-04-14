From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Mon, 14 Apr 2025 20:00:31 +0000
Message-ID: <398653.rc2042848453@nixpkgs.nixlore.dev>
In-Reply-To: <398653.patch.83c1b8dce355@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.patch.83c1b8dce355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2042848453
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -53,7 +59,6 @@ buildPythonPackage rec {
>    dontUseCmakeConfigure = true;
>  
>    buildInputs = [
> -    opencl-headers
>      pybind11
>    ] ++ os-specific-buildInputs;

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
    ocl-icd
    opencl-headers
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    apple-sdk_15
  ];
```
This is a more common syntax.
