From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 14:12:08 +0000
Message-ID: <389036.rc1991593512@nixpkgs.nixlore.dev>
In-Reply-To: <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev> <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#discussion_r1991593512
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -176,12 +178,14 @@ stdenv.mkDerivation (finalAttrs: {
>            # compiler=_ line that should be replaced by a compiler=#2 string, where
>            # #2 is the 2nd value in the list.
>            "cc" = [
> -            "gcc"
> -            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc"
> +            # "$CC" is equivalent to ${"clang" if stdenv.hostPlatform.isDarwin else "gcc"}

That's somewhat correct but a very confusing comment! How about:

```suggestion
            # "$CC" is expanded by the executing shell in the substituteInPlace
            # commands to the name of the compiler ("clang" for Darwin and
            # "gcc" for Linux)
```
