From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Thu, 21 Mar 2024 14:53:01 +0000
Message-ID: <297590.rc1534077404@nixpkgs.nixlore.dev>
In-Reply-To: <297590.patch.a724abdad8a7@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev> <297590.patch.a724abdad8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#discussion_r1534077404
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh
> @@ -2,7 +2,14 @@
> [...]
> +
> +[[ -n ${autoFixElfFiles_Once-} ]] && return
> +declare -g autoFixElfFiles_Once=1
> +
> +echo "Sourcing auto-fix-elf-files.sh"
> +
> +declare -ag elfPrependRunpaths
> +declare -ag elfAddRunpaths

This doesn't help, `elfAddRunpaths` set in derivations (without `__structuredAttrs`) are still interpreted as strings with spaces
