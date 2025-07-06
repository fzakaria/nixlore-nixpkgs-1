From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Sun, 06 Jul 2025 17:19:26 +0000
Message-ID: <421280.rc2188479437@nixpkgs.nixlore.dev>
In-Reply-To: <421280.rc2188471524@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev> <421280.rc2188471524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2188479437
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

Prolly not with any details, so I'll try to do some builds with debug symbols and get a proper trace of the segfault.

Though searches online and upstream issues & comments suggest that this allocator has known-issues that lead to segfaults like this (like breaking across `fork()`s, which is why our PHP packages set and OpenSUSE in general is not enabling it), and it's explicitly marked as experimental… Iunno if we should be enabling this in general, but I didn't want to make a decision like that in this PR.
