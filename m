From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Mon, 19 Aug 2024 19:13:50 +0000
Message-ID: <335682.rc1722238098@nixpkgs.nixlore.dev>
In-Reply-To: <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r1722238098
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

I don't think you actually need a function do create cmakeDefaultFlags. You could just do it on the top-level of the file. The `zig` setup hooks do something similar.
