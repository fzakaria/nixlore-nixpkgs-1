From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zip: fix build with GCC 14
Date: Tue, 26 Nov 2024 16:34:18 +0000
Message-ID: <359020.rc1858870829@nixpkgs.nixlore.dev>
In-Reply-To: <359020.patch.584da3b7cef1@nixpkgs.nixlore.dev>
References: <359020@nixpkgs.nixlore.dev> <359020.patch.584da3b7cef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359020#discussion_r1858870829
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zip/package.nix b/pkgs/by-name/zi/zip/package.nix
> @@ -50,5 +70,7 @@ stdenv.mkDerivation rec {
>      platforms = platforms.all;
>      maintainers = with maintainers; [ RossComputerGuy ];
>      mainProgram = "zip";
> +    # GCC 14 miscompiles this package

We do not know that it’s a miscompilation. Miscompilation is when correct code is compiled in a way that breaks its semantics. When code has undefined behaviour, it can not be miscompiled; a correct optimization, that preserves the behaviour of all well‐defined code, can cause code with undefined behaviour to behave in ways that are unexpected if you don’t code’s behaviour is, well, undefined. There is ample evidence that this package has contained a large amount of undefined behaviour in the past and likely still does, so although this situation concerns me, let’s not leap to implying it’s a bug in GCC.

```suggestion
    # Runtime failures with GCC 14 when building OpenJDK 8, likely
    # relating to UB or if not then a compiler bug:
    #
    #     zip I/O error: No such file or directory
    #     zip error: Could not create output file (was replacing the original zip file)
    #     make[2]: *** [CreateJars.gmk:659: /build/source/build/linux-x86_64-normal-server-release/images/src.zip] Error 1
    #
    # TODO: Investigate this situation properly or replace this package
    # with one that’s adequately maintained upstream.
```
