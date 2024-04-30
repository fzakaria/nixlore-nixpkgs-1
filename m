From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 01:06:28 +0000
Message-ID: <307833.rc1584005168@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584005168
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -161,22 +167,25 @@ stdenv.mkDerivation (finalAttrs: {
>        "-DWITH_SDL=OFF"
>        "-DWITH_TBB=ON"
>        "-DWITH_USD=ON"
> -
> +      "-DWITH_CYCLES_OSL=ON"
> +      "-DSSE2NEON_INCLUDE_DIR=${sse2neon}/lib"

Why are these being added to non-Darwin? Commit is unbreak Darwin—shouldn’t they be conditioned on Darwin?
