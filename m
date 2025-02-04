From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: set CMAKE_BUILD_PARALLEL_LEVEL
Date: Tue, 04 Feb 2025 07:19:36 +0000
Message-ID: <377192.rc1940623546@nixpkgs.nixlore.dev>
In-Reply-To: <377192.patch.faaacb5ce2c8@nixpkgs.nixlore.dev>
References: <377192@nixpkgs.nixlore.dev> <377192.patch.faaacb5ce2c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377192#discussion_r1940623546
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -131,6 +131,9 @@ cmakeConfigurePhase() {
>          enableParallelBuilding=1
>          echo "cmake: enabled parallel building"
>      fi
> +    if [[ $enableParallelBuilding -ne 0 ]]; then

Even tho not strictly necessary in `[[`, it is still good practice to always quote `$var`s. It is also done that way in the other places where `[[` is used in this file.
