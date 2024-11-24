From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: improve prepending and appending derivation arguments in bash code
Date: Sun, 24 Nov 2024 22:13:35 +0000
Message-ID: <357052.rc1855553572@nixpkgs.nixlore.dev>
In-Reply-To: <357052.patch.d86588d23033@nixpkgs.nixlore.dev>
References: <357052@nixpkgs.nixlore.dev> <357052.patch.d86588d23033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357052#discussion_r1855553572
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -136,12 +136,12 @@ in stdenv.mkDerivation rec {
> [...]
> +    appendToVar sconsFlags "CC=$CC"
> +    appendToVar sconsFlags "CXX=$CXX"
>    '' + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> -    sconsFlags+=" AR=$AR"
> +    appendToVar sconsFlags "AR=$AR"
>    '' + lib.optionalString stdenv.hostPlatform.isAarch64 ''
> -    sconsFlags+=" CCFLAGS='-march=armv8-a+crc'"
> +    appendToVar sconsFlags "CCFLAGS='-march=armv8-a+crc'"

`"CCFLAGS='-march=armv8-a+crc'"` doesn't seem right, especially since `scons`'s setup hook takes good care of the flags and doesn't do Bash expansion before execution. In addition, quoting doesn't appear elsewhere in Nixpkgs.

```suggestion
    appendToVar sconsFlags "CCFLAGS=-march=armv8-a+crc"
```
