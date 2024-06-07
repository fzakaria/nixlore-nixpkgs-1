From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: fix compiling with llvm
Date: Fri, 07 Jun 2024 07:14:23 +0000
Message-ID: <317942.rc1630754201@nixpkgs.nixlore.dev>
In-Reply-To: <317942.patch.b51cf6ec0e0b@nixpkgs.nixlore.dev>
References: <317942@nixpkgs.nixlore.dev> <317942.patch.b51cf6ec0e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317942#discussion_r1630754201
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9494,15 +9494,7 @@ with pkgs;
> [...]
> -    #  .arch i386
> -    #  ^
> -    # purgatory/arch/i386/entry32-16.S:115:11: error: unknown token in expression
> -    #  ljmp %cs:*(realdest - entry16)
> -    #           ^
> -    # make: *** [Makefile:128: purgatory/arch/i386/entry32-16.o] Error 1
> -    stdenv = gccStdenv;
> +    stdenv = if (stdenv.targetPlatform.useLLVM or false) then clangStdenv else gccStdenv;

```suggestion
```
i think this can just get deleted.
