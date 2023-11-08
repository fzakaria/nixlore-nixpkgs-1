From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 05:35:50 +0000
Message-ID: <265935.rc1386017461@nixpkgs.nixlore.dev>
In-Reply-To: <265935.rc1386009523@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.rc1386009523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386017461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -408,14 +409,28 @@ lib.pipe ((callFile ./common/builder.nix {}) ({
> [...]
> +  preBuild = ''
> +    makeFlagsArray+=('STRIP=${lib.getBin darwin.cctools-port}/bin/${stdenv.cc.targetPrefix}strip')
> +  '';
>  } // optionalAttrs (!atLeast7) {
>    env.langJava = langJava;
>  } // optionalAttrs atLeast6 {
> -  NIX_LDFLAGS = lib.optionalString  hostPlatform.isSunOS "-lm";
> +  env.NIX_LDFLAGS = lib.optionalString hostPlatform.isSunOS "-lm";

See
- https://github.com/NixOS/nixpkgs/pull/266193
