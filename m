From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sun, 27 Oct 2024 15:40:19 +0000
Message-ID: <343246.rc1818126781@nixpkgs.nixlore.dev>
In-Reply-To: <343246.rc1818064271@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.rc1818064271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1818126781
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -48,47 +52,51 @@ buildPythonPackage {
> [...]
> -      in
> -      ''make CUDA_VERSION=${cudaVersion} cuda${cudaMajorVersion}x''
> -    else
> -      ''make CUDA_VERSION=CPU cpuonly'';
> -
> -  nativeBuildInputs = [
> +  build-system = [
> +    cmake

It uses `python312Packages.cmake` but this is what every other python packages do as well.
