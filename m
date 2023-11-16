From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbps: 0.59.1 -> 0.59.2; fix build
Date: Thu, 16 Nov 2023 21:11:41 +0000
Message-ID: <267383.rc1396340567@nixpkgs.nixlore.dev>
In-Reply-To: <267383.patch.8da26616fd2d@nixpkgs.nixlore.dev>
References: <267383@nixpkgs.nixlore.dev> <267383.patch.8da26616fd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267383#discussion_r1396340567
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/xbps/default.nix b/pkgs/tools/package-management/xbps/default.nix
> @@ -17,14 +17,9 @@ stdenv.mkDerivation rec {
> [...]
> -      hash = "sha256-CmyZdsHStPsELdEgeJBWIbXIuVeBhv7VYb2uGYxzUWQ=";
> -    })
>    ];
>  
> -  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=deprecated-declarations";
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error";
>  
>    postPatch = ''

```suggestion
  postPatch = ''
    # https://github.com/void-linux/xbps/issues/576
    substituteInPlace bin/xbps-fbulk/main.c lib/util.c lib/external/dewey.c lib/external/fexec.c \
      --replace '#define _BSD_SOURCE' '#define _DEFAULT_SOURCE' \
      --replace '# define _BSD_SOURCE' '#define _DEFAULT_SOURCE'
  
```
