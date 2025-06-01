From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 19:41:41 +0000
Message-ID: <412888.rc2119496670@nixpkgs.nixlore.dev>
In-Reply-To: <412888.patch.c5c96d02b137@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev> <412888.patch.c5c96d02b137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#discussion_r2119496670
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -106,23 +87,35 @@ stdenv.mkDerivation rec {
>    doInstallCheck = true;
>    installCheckTarget = "check";
>  
> +  preInstallCheck = ''
> +    export TZDIR="${tzdata}/share/zoneinfo"

Instead of using `TZDIR` you can patch in absolute paths to the timezone data, this should also work with musl, not sure about darwin.

EDIT: Looking [at the code](https://github.com/apple-oss-distributions/Libc/blob/63976b830a836a22649b806fe62e8614fe3e5555/stdtime/FreeBSD/localtime.c#L690), Apple's libc also supports specifying absolute paths in `TZ`. 

```suggestion
    substituteInPlace tests/shtest \
      --replace-fail "TZ=" "TZ=${tzdata}/share/zoneinfo/"
```
