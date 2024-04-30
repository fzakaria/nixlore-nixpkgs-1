From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 01:08:09 +0000
Message-ID: <307833.rc1584005828@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584005828
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -227,15 +236,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        zstd
> -    ]
> -    ++ lib.optionals (!stdenv.isAarch64) [
> +      sse2neon
>        embree
> +      openvdb
>        (openimagedenoise.override { inherit cudaSupport; })
> +      # osl

What does this comment mean?
