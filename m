From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 16 May 2024 20:34:44 +0000
Message-ID: <311836.rc1603997875@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.d9c9da5d6596@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.d9c9da5d6596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1603997875
X-GitHub-Login: rrbutani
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

Was changing this from `stdenv.isDarwin` to `stdenv.targetPlatform.isDarwin` intentional?
