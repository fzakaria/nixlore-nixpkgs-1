From: "kmittman" <kmittman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Mon, 08 Apr 2024 16:01:16 +0000
Message-ID: <301416.rc1556084671@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1551569520@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1551569520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1556084671
X-GitHub-Login: kmittman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/ON-CROSS-COMPILATION.md b/pkgs/development/cuda-modules/ON-CROSS-COMPILATION.md
> @@ -0,0 +1,94 @@
> [...]
> +benefits, only drawbacks, to using or maintaining the CUDA Toolkit runfile
> +installer in Nixpkgs.
> +
> +### Problem
> +
> +As the only way to cross-compile CUDA software, further work on
> +cross-compilation would necessitate packaging the Debian CUDA Toolkit installers
> +-- a highly non-trivial task. Beyond the difficulties inherent in repackaging a

Hmmm, I'm not entirely sure why these issues are cropping up, seems to be related to the `targets/` directory symlinks.

The binaries are the same, they are built once per platform/version and then packaged into each format; some formats (Conda and Python wheels) involve `patchelf`.

I would expect the "binary archive" tarballs, Debian packages, and RPM packages to be bit-identical.

The cross-packages are more-or-less a subset of the native packages; some libraries provide stub files, while others use the native runtime.
