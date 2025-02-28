From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Fri, 28 Feb 2025 09:18:09 +0000
Message-ID: <369375.rc1975076280@nixpkgs.nixlore.dev>
In-Reply-To: <369375.rc1957511172@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev> <369375.rc1957511172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#discussion_r1975076280
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
> @@ -1,65 +1,82 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-BX3kc629FOh5cnD6Sa/69wKdhmhT3Rpz5ZvhnD4MclQ=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-veaqAbSJvoUzkn1OLYY3t3y9Bh8dzuenpLGO2yz/yaM=";
>    };
>  
>    patches = [
> +    # these 3 patches fix nixosTests.rasdaemon for v0.8.2

that `--enable-all` we're using makes it so I can't disable cxl support

```ac
AS_IF([test "x$enable_cxl" = "xyes" || test "x$enable_all" == "xyes"], [
  AC_DEFINE(HAVE_CXL,1,"have CXL events collect")
  AC_SUBST([WITH_CXL])
])
AM_CONDITIONAL([WITH_CXL], [test x$enable_cxl = xyes || test x$enable_all == xyes])
```
