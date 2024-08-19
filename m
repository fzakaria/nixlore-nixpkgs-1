From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Mon, 19 Aug 2024 21:25:25 +0000
Message-ID: <335682.rc1722365518@nixpkgs.nixlore.dev>
In-Reply-To: <335682.rc1722238098@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.rc1722238098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r1722365518
X-GitHub-Login: wolfgangwalther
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

Ah, ok, I see now why we need a function.
