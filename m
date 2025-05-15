From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: 2.2.0 -> 2.4.1
Date: Thu, 15 May 2025 18:17:25 +0000
Message-ID: <407403.rc2091738326@nixpkgs.nixlore.dev>
In-Reply-To: <407403.patch.ade11f7e2797@nixpkgs.nixlore.dev>
References: <407403@nixpkgs.nixlore.dev> <407403.patch.ade11f7e2797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407403#discussion_r2091738326
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wamr/package.nix b/pkgs/by-name/wa/wamr/package.nix
> @@ -7,32 +7,43 @@
> [...]
> +    hash = "sha256-Qz1Onig++J4V2dpse6n8WADEuJPqTpXK5B+fQml8C2E=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +  cmakeFlags = [
> +    "-DWAMR_BUILD_SIMD=0"

Going to see how feasible enabling SIMD is, given we package simde already it shouldn't be hard. Leaving this here so I remember.
