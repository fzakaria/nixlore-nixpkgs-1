From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server_8_0: fix compiling on darwin
Date: Mon, 28 Apr 2025 08:39:15 +0000
Message-ID: <401322.rc2063189875@nixpkgs.nixlore.dev>
In-Reply-To: <401322.patch.321d3dbbbdd5@nixpkgs.nixlore.dev>
References: <401322@nixpkgs.nixlore.dev> <401322.patch.321d3dbbbdd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401322#discussion_r2063189875
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
> @@ -62,6 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
>  
>    patches = [
> +    # adapted from mysql80's llvm 19 fixes
> +    ./libcpp-fixes.patch
> +    # https://github.com/percona/percona-server/pull/5537
> +    # https://github.com/Homebrew/homebrew-core/pull/204799
> +    ./ps-9641.patch

```suggestion
      (fetchpatch {
        name = "fix-system-ssl-error.patch";
        url = "https://github.com/percona/percona-server/pull/5537/commits/a693e5d67abf6f27f5284c86361604babec529c6.patch";
        hash = "";
      })
```

How about using `fetchpatch` along with a brief comment describing what the patch fixes?
