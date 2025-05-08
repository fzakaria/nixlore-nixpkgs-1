From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_12_9: init at 12.9.1
Date: Thu, 08 May 2025 16:06:10 +0000
Message-ID: <405286.rc2080031290@nixpkgs.nixlore.dev>
In-Reply-To: <405286.patch.d697bfcf7b20@nixpkgs.nixlore.dev>
References: <405286@nixpkgs.nixlore.dev> <405286.patch.d697bfcf7b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405286#discussion_r2080031290
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
> @@ -292,15 +295,24 @@ backendStdenv.mkDerivation rec {
> [...]
>      + lib.optionalString (lib.versionAtLeast version "12.6") ''
>        find $out -name '*python3.8*' -delete
>      ''
> +    # Python 3.9 is not in nixpkgs anymore, delete Python 3.9 cuda-gdb support
> +    # to avoid autopatchelf failing to find libpython3.9.so.
> +    + lib.optionalString (lib.versionAtLeast version "12.9") ''
> +      find $out -name '*python3.9*' -delete
> +    ''

I think this is the correct way how to do it.

If python3.9 is not available anymore, then it surely affects older CUDA versions too.

See also related commit bc27118dc756edc5e2633f7a787878ae98b6b4cb which is already in master - I wonder why that commit uses `versionAtLeast 12.5` while cudatoolkit uses `versionAtLeast 12.6`

Let's also add python312 on line 159 

```suggestion
    # Python 3.8 and 3.9 are not in nixpkgs anymore, delete Python 3.{8,9} cuda-gdb support
    # to avoid autopatchelf failing to find libpython3.{8,9}.so.
    + lib.optionalString (lib.versionAtLeast version "12.6") ''
      find $out -name '*python3.8*' -delete
      find $out -name '*python3.9*' -delete
    ''
```
