From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeak: fix build with LLVM 16
Date: Sat, 18 Nov 2023 17:32:55 +0000
Message-ID: <268227.rc1398243580@nixpkgs.nixlore.dev>
In-Reply-To: <268227.rc1398128596@nixpkgs.nixlore.dev>
References: <268227@nixpkgs.nixlore.dev> <268227.rc1398128596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268227#discussion_r1398243580
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17287,7 +17287,9 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) SystemConfiguration CoreFoundation Security;
>    };
>  
> -  squeak = callPackage ../development/compilers/squeak { };
> +  squeak = callPackage ../development/compilers/squeak {
> +    stdenv = clangStdenv;

When omitted, `nix-build -A squeak` errors as follows:

```
Configuring Squeak 5.0-202003021730 (5.3-19459-64bit) for x86_64-pc-linux-gnu

checking whether make sets $(MAKE)... yes
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/build/source/build.linux64x64/squeak.cog.spur/build':
configure: error: C compiler cannot create executables
See `config.log' for more details
```

I don't know why, in the default stdenv, it detects clang, as it's no longer passed into the environment. If I pass in `gccStdenv`, `clang` is still detected.

So, yes, I think this does have to be `clangStdenv`.
