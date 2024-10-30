From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 16:36:40 +0000
Message-ID: <337010.rc1823004983@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1822660825@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1822660825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1823004983
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "out"
> +    "lib"
> +    "dev"
> +  ];
> +
> +  nativeBuildInputs = [
> +    nasm
> +    pkgsBuildBuild.binutils-unwrapped

Well no. It only uses the `strings` utility:
```
    if (${cross_prefix}strings -a conftest.o | grep -q BIGE) && (${cross_prefix}strings -a conftest.o | grep -q FPendian) ; then
        define WORDS_BIGENDIAN
        CPU_ENDIAN="big-endian"
    elif !(${cross_prefix}strings -a conftest.o | grep -q EGIB && ${cross_prefix}strings -a conftest.o | grep -q naidnePF) ; then
        die "endian test failed"
    fi
```
In fact it may be easier to just substitute the proper path to strings there.
