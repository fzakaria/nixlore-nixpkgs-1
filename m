From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd.sys (OpenBSD kernel): init
Date: Tue, 12 Nov 2024 21:05:40 +0000
Message-ID: <353935.rc1838770318@nixpkgs.nixlore.dev>
In-Reply-To: <353935.rc1834695906@nixpkgs.nixlore.dev>
References: <353935@nixpkgs.nixlore.dev> <353935.rc1834695906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353935#discussion_r1838770318
X-GitHub-Login: artemist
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

I think I misunderstood how exactly people were formatting this method, so my searches didn't find examples. Hopefully this is better.
