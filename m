From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 04 Apr 2024 15:34:11 +0000
Message-ID: <301416.rc1551931768@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1551569520@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1551569520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1551931768
X-GitHub-Login: SomeoneSerge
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

> Superficially, I can say there's something going on with host-* and target-* subdirectories present in the CUDA Toolkit (of all kinds, I believe, cross or not).

So, probably similar to what you encountered in https://github.com/NixOS/nixpkgs/pull/296219 then.

> I worry they're compiled differently from NVIDIA's sources in such a way that we cannot mimic the changes necessary for cross-compilation in an ad-hoc manner.

This is a possibility, but that would be... a strange decision on nvidia's part, because nvcc is more or less a wrapper for gcc and binutils which do the real compilation, and we have all the tools to configure gcc for cross-compilation

> At any rate, it would require more time than I'm able to allocate.

That's more than fair, but I don't think we should be adding any documentation about something being "fundamentally impossible".
