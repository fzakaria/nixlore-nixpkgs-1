From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Thu, 31 Jul 2025 17:11:30 +0000
Message-ID: <335682.rc2245950875@nixpkgs.nixlore.dev>
In-Reply-To: <335682.rc1722238098@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.rc1722238098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r2245950875
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -93,38 +73,64 @@ cmakeConfigurePhase() {
> [...]
> +        mkdir -p "$cmakeBuildDir"
> +        cd "$cmakeBuildDir"
> +        : ${cmakeDir:=..}
> +    else
> +        : ${cmakeDir:=.}
> +    fi
> +
> +    genCmakeDefaultFlags

> How about we define a Bash array `cmakeDefaultFlags` containing the `CMakeLists.txt`-independent flags, and separate functions to add the docstring default?

I implemented the former, and leave the latter after we add the structural `cmakeDefinitions` support.
