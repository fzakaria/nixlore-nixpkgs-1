From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: build against system lcms2
Date: Tue, 26 Nov 2024 09:41:43 +0000
Message-ID: <359039.rc1858144545@nixpkgs.nixlore.dev>
In-Reply-To: <359039.rc1857432534@nixpkgs.nixlore.dev>
References: <359039@nixpkgs.nixlore.dev> <359039.rc1857432534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359039#discussion_r1858144545
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
> @@ -121,6 +124,11 @@ stdenv.mkDerivation rec {
>    # the second substitution fix regex for a2x script
>    # https://github.com/libjxl/libjxl/pull/3842
>    postPatch = ''
> +    # Make sure we do not accidentally build against some of the vendored dependencies
> +    # If it asks you to "run deps.sh to fetch the build dependencies", then you are probably missing a JPEGXL_FORCE_SYSTEM_* flag
> +    shopt -s extglob
> +    rm -rf third_party/!(sjpeg)/

Done
