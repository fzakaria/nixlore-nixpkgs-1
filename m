From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.sys: fix build
Date: Mon, 20 Nov 2023 02:26:43 +0000
Message-ID: <268204.rc1398602340@nixpkgs.nixlore.dev>
In-Reply-To: <268204.rc1398183408@nixpkgs.nixlore.dev>
References: <268204@nixpkgs.nixlore.dev> <268204.rc1398183408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268204#discussion_r1398602340
X-GitHub-Login: astro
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

Sadly I wasn't able to override the flag.

Moved to sys-headers.
