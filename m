From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sat, 02 Mar 2024 18:01:44 +0000
Message-ID: <289690.rc1510013711@nixpkgs.nixlore.dev>
In-Reply-To: <289690.r1912699586@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.r1912699586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1510013711
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/make-texinfo.nix b/pkgs/development/tools/misc/texinfo/make-texinfo.nix
> @@ -41,8 +47,8 @@ stdenv.mkDerivation {
>  
>    # ncurses is required to build `makedoc'
>    # this feature is introduced by the ./cross-tools-flags.patch
> -  NATIVE_TOOLS_CFLAGS = if crossBuildTools then "-I${getDev buildPackages.ncurses}/include" else null;
> -  NATIVE_TOOLS_LDFLAGS = if crossBuildTools then "-L${getLib buildPackages.ncurses}/lib" else null;
> +  NATIVE_TOOLS_CFLAGS = if crossBuildTools then "-I${lib.getDev buildPackages.ncurses}/include" else null;
> +  NATIVE_TOOLS_LDFLAGS = if crossBuildTools then "-L${lib.getLib buildPackages.ncurses}/lib" else null;

```suggestion
  env = {
    NATIVE_TOOLS_CFLAGS = if crossBuildTools then "-I${lib.getDev buildPackages.ncurses}/include" else null;
    NATIVE_TOOLS_LDFLAGS = if crossBuildTools then "-L${lib.getLib buildPackages.ncurses}/lib" else null;
  };
```

P.S.: shouldn't they be `""` instead of `null`? Nulls are discouraged.
