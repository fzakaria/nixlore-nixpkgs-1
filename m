From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 16 May 2024 21:25:54 +0000
Message-ID: <311836.rc1604059264@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1603997875@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1603997875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1604059264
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

The make rules are always a build-time input to something, so I don't really get the sense of getting in the host platform of the rules themselves (i.e. the build platform of the thing to be built).
