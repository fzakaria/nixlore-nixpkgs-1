From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Wed, 31 Jul 2024 10:40:43 +0000
Message-ID: <330477.rc1698296313@nixpkgs.nixlore.dev>
In-Reply-To: <330477.rc1698226654@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev> <330477.rc1698226654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#discussion_r1698296313
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volk2/package.nix b/pkgs/by-name/vo/volk2/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +      # offset 14335 in1: -1.03372 in2: -1.03371 tolerance was: 1e-05
> +      # volk_32f_log2_32f: fail on arch neon
> +      "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;qa_volk_32f_log2_32f"
> +    ];
> +
> +  postInstall = lib.optionalString (!stdenv.isDarwin) ''
> +    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libvolk.so)

> Please put removeReferencesTo into nativeBuildInputs

Good idea.
