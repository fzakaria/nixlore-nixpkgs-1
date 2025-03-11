From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensubdiv: Get building for windows
Date: Tue, 11 Mar 2025 01:46:29 +0000
Message-ID: <290096.rc1988238219@nixpkgs.nixlore.dev>
In-Reply-To: <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
References: <290096@nixpkgs.nixlore.dev> <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290096#discussion_r1988238219
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
> @@ -38,15 +38,15 @@ stdenv.mkDerivation rec {
> [...]
> +      python3
>      ]
>      ++ lib.optional cudaSupport [
>        cudaPackages.cuda_nvcc
>      ];
>    buildInputs =
> -    [
> +    lib.optionals (!stdenv.hostPlatform.isWindows) [

Perhaps

```suggestion
    lib.optionals stdenv.hostPlatform.isUnix [
```
