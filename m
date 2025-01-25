From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Sat, 25 Jan 2025 21:05:35 +0000
Message-ID: <376792.rc1929609601@nixpkgs.nixlore.dev>
In-Reply-To: <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
References: <376792@nixpkgs.nixlore.dev> <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792#discussion_r1929609601
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -43,28 +43,20 @@ buildPythonPackage {
> [...]
> -      (substituteAll (
> -        {
> -          src = ./0002-nvidia-amd-driver-short-circuit-before-ldconfig.patch;
> -        }
> -        // lib.optionalAttrs rocmSupport { libhipDir = "${lib.getLib rocmPackages.clr}/lib"; }
> -        // lib.optionalAttrs cudaSupport {
> -          libcudaStubsDir = "${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs";
> -          ccCmdExtraFlags = "-Wl,-rpath,${addDriverRunpath.driverLink}/lib";

`ccCmdExtraFlags` has been dead code since the file was named this way.
