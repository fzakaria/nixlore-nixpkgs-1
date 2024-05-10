From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ustr: adopt, use fetchgit instead of fetchurl, migrate to by-name
Date: Fri, 10 May 2024 02:34:34 +0000
Message-ID: <310473.rc1596184461@nixpkgs.nixlore.dev>
In-Reply-To: <310473.rc1596174655@nixpkgs.nixlore.dev>
References: <310473@nixpkgs.nixlore.dev> <310473.rc1596174655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310473#discussion_r1596184461
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/ustr/package.nix b/pkgs/by-name/us/ustr/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
> +
> +  # Fix detection of stdint.h
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "have_stdint_h=0" "have_stdint_h=1"
> +    substituteInPlace ustr-import.in \
> +      --replace "USTR_CONF_HAVE_STDINT_H=0" "USTR_CONF_HAVE_STDINT_H=1"

Oh thanks, it also helped me to fix `USTR_CONF_HAVE_STDINT_H=0` => `USTR_CONF_HAVE_STDINT_H 0`
