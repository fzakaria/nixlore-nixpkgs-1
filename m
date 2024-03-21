From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Thu, 21 Mar 2024 01:03:54 +0000
Message-ID: <297590.rc1533111170@nixpkgs.nixlore.dev>
In-Reply-To: <297590.patch.a725317c923e@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev> <297590.patch.a725317c923e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#discussion_r1533111170
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-driver-runpath-hook.sh b/pkgs/development/cuda-modules/setup-hooks/auto-add-driver-runpath-hook.sh
> @@ -1,8 +1,11 @@
> [...]
> +declare -g autoAddDriverRunpath_Once=1
> +
> +echo "Sourcing auto-add-driver-runpath-hook.sh"
>  
>  if [ -z "${dontUseAutoAddDriverRunpath-}" ]; then
> -  echo "Using autoAddDriverRunpath"
> -  postFixupHooks+=("autoFixElfFiles addDriverRunpath")
> +  elfPrependRunpaths+=( "@driverLink@/lib" )

CC @jonringer
