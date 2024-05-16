From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 16 May 2024 21:26:07 +0000
Message-ID: <311836.rc1604059441@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1603997875@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1603997875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1604059441
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix b/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix
> @@ -0,0 +1,75 @@
> [...]
> +        --replace '-g ''${DEBUGGRP}' ""
> +
> +       substituteInPlace $BSDSRCDIR/share/mk/bsd.lib.mk \
> +         --replace '_INSTRANLIB=''${empty(PRESERVE):?-a "''${RANLIB} -t":}' '_INSTRANLIB='
> +       substituteInPlace $BSDSRCDIR/share/mk/bsd.kinc.mk \
> +         --replace /bin/rm rm
> +    ''
> +    + lib.optionalString stdenv.targetPlatform.isDarwin ''

I don't know the purpose of this bit though, which doesn't help either.
