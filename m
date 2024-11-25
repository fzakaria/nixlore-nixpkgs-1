From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: build against system lcms2
Date: Mon, 25 Nov 2024 22:38:52 +0000
Message-ID: <359039.rc1857432534@nixpkgs.nixlore.dev>
In-Reply-To: <359039.patch.529e1f484184@nixpkgs.nixlore.dev>
References: <359039@nixpkgs.nixlore.dev> <359039.patch.529e1f484184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359039#discussion_r1857432534
X-GitHub-Login: emilazy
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

I like to use subshells when setting shell options to not risk disrupting any glue code / later phases and hooks / etc.
```suggestion
    (
      shopt -s extglob
      rm -rf third_party/!(sjpeg)/
    )
```
