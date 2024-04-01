From: "mukilan" <mukilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix NDK toolchains
Date: Mon, 01 Apr 2024 05:08:47 +0000
Message-ID: <300386.rc1545965879@nixpkgs.nixlore.dev>
In-Reply-To: <300386.rc1545756185@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev> <300386.rc1545756185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386#discussion_r1545965879
X-GitHub-Login: mukilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -58,6 +59,14 @@ deployAndroidPackage rec {
> [...]
>        wrapProgram "$(pwd)/$progname" --prefix PATH : "${runtime_paths}"
>      done
> +    # wrab executables in toolchains
> +    find $out/libexec/android-sdk/ndk/${package.revision}/toolchains -type d -name bin | while read bindir; do
> +      find $bindir -maxdepth 1 -type f -executable | while read progname; do
> +        wrapProgram "$progname"\
> +          --prefix PATH : "${runtime_paths}"\
> +          --prefix LD_LIBRARY_PATH : ${lib_paths}

Thanks for the explanation @hadilq, it makes sense globally overriding `LD_LIBRARY_PATH` was the issue in my case. Sadly, I won't be time to test this patch until next week, so feel free to go ahead. Thanks again for fixing this!
