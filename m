From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Fri, 11 Jul 2025 08:41:18 +0000
Message-ID: <421280.rc2200088809@nixpkgs.nixlore.dev>
In-Reply-To: <421280.rc2188471524@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev> <421280.rc2188471524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2200088809
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
> @@ -3,7 +3,8 @@
>    stdenv,
>    fetchurl,
>    updateAutotoolsGnuConfigScriptsHook,
> -  withJitSealloc ? true,
> +  # Causes consistent segfaults on ELFv1 PPC64 when trying to use Perl regex in gnugrep
> +  withJitSealloc ? !(stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isAbiElfv1),

Built with debug symbols and got a backtrace under gdb, reported upstream as https://github.com/PCRE2Project/pcre2/issues/762. Will be putting this link into the comment here.

I also have patches for the other packages to properly fix their tests, so I'll add them unconditionally and retarget this PR at staging.
