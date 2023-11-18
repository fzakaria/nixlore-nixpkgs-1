From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.sys: fix build
Date: Sat, 18 Nov 2023 10:18:48 +0000
Message-ID: <268204.rc1398183408@nixpkgs.nixlore.dev>
In-Reply-To: <268204.patch.32ec12551fba@nixpkgs.nixlore.dev>
References: <268204@nixpkgs.nixlore.dev> <268204.patch.32ec12551fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268204#discussion_r1398183408
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -655,12 +655,19 @@ in makeScopeWithSplicing' {
> [...]
>      pname = "sys";
>      installPhase = null;
>      noCC = false;
>      dontBuild = false;
> -  };
> +    postPatch = ''
> +      ${attrs.postPatch}
> +      substituteInPlace sys/conf/Makefile.kern.inc --replace "-Wa,--fatal-warnings" ""

Could we do this without a patch?  Something like putting `-Wa,--no-fatal-warnings` in NIX_CFLAGS_COMPILE?

Also, it would be nicer to do these things in sys-headers, to keep them as close as possible.
