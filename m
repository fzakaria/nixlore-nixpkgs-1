From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd.sys (OpenBSD kernel): init
Date: Fri, 08 Nov 2024 16:30:44 +0000
Message-ID: <353935.rc1834695906@nixpkgs.nixlore.dev>
In-Reply-To: <353935.patch.34065832055a@nixpkgs.nixlore.dev>
References: <353935@nixpkgs.nixlore.dev> <353935.patch.34065832055a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353935#discussion_r1834695906
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sys.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sys.nix
> @@ -0,0 +1,55 @@
> [...]
> +    ln -s ${pkgsBuildTarget.binutils}/bin/${pkgsBuildTarget.binutils.targetPrefix}ld $TMP/bin/ld
> +
> +    cd compile/${baseConfig}/obj
> +
> +    # The Makefile claims it needs includes, but it really doesn't.
> +    # Tell it includes aren't real and can't hurt it.
> +    echo 'includes:' >>Makefile
> +  '';

Can we move these comments outside the string literals so changing them doesn't case rebuilds?
