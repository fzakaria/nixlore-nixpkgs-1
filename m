From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix NDK toolchains
Date: Mon, 20 May 2024 21:14:15 +0000
Message-ID: <300386.rc1607298835@nixpkgs.nixlore.dev>
In-Reply-To: <300386.rc1607161655@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev> <300386.rc1607161655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386#discussion_r1607298835
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -6,6 +6,7 @@ let
>    runtime_paths = lib.makeBinPath (with pkgsHostHost; [
>      coreutils file findutils gawk gnugrep gnused jdk python3 which
>    ]) + ":${platform-tools}/platform-tools";
> +  lib_paths = lib.makeLibraryPath (with pkgs; [ libcxx ]);

Well I think that this is kind of related, and somewhat the same issue, but just another manifestation of it?
I just think we may want to find a watertight solution for all these kinds of problems, as these libraries are bundled in the ndk (`libcxx` is just the most obvious one).

Out of curiosity I've tried:

```
          --prefix LD_LIBRARY_PATH : $out/libexec/android-sdk/ndk/${package.revision}/toolchains/llvm/prebuilt/linux-x86_64/lib
```

in line 67 instead. This also seems to fix the issue, and may be even more correct, as it uses the libraries in defined in the ndk (thus potentially fewer problems with version mismatch?) (apart from the hardcoded `linux-x86_64` platform).
But I'm not sure if it's the best solution...
