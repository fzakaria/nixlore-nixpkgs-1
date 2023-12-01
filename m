From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: fix runtime crash due to llvm-strip args
Date: Fri, 01 Dec 2023 16:35:57 +0000
Message-ID: <271459.rc1412341122@nixpkgs.nixlore.dev>
In-Reply-To: <271459.patch.0f0b89fc7bce@nixpkgs.nixlore.dev>
References: <271459@nixpkgs.nixlore.dev> <271459.patch.0f0b89fc7bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271459#discussion_r1412341122
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
> @@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs .
> +  ''
> +  # Darwin uses `llvm-strip`, which results in a crash at runtime in assembly-based routines when `-x` is specified.
> +  + lib.optionalString stdenv.isDarwin ''

Does the clangStdenv generally do this? If so, perhaps this would be more appropriate

```suggestion
  + lib.optionalString stdenv.isClang ''
```
