From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_12_9: init at 12.9.1
Date: Thu, 17 Jul 2025 14:41:40 +0000
Message-ID: <405286.rc2213548600@nixpkgs.nixlore.dev>
In-Reply-To: <405286.rc2080031290@nixpkgs.nixlore.dev>
References: <405286@nixpkgs.nixlore.dev> <405286.rc2080031290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405286#discussion_r2213548600
X-GitHub-Login: danieldk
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

Fixed.
