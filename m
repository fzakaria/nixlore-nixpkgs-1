From: "carenas" <carenas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Mon, 14 Jul 2025 14:49:30 +0000
Message-ID: <421280.rc2205136438@nixpkgs.nixlore.dev>
In-Reply-To: <421280.rc2188471524@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev> <421280.rc2188471524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2205136438
X-GitHub-Login: carenas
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

FWIW, it is not only documented as experimental AND explained to have several bugs to help discourage people, but specifically to make any user clear that it is NEVER intended to be enabled unless it is used in a very controlled setup (therefore in a library that was compiled statically and linked int a binary that wouldn't trigger them).

there is no justification for building this in a library that is linked dynamically and used broadly for any reason, specially if it is to try to workaround a specific control like MemoryDenyWriteExecute=true, because it doesn't even do that.

it is a hack, AND is still vulnerable to the same issue that denying pages that are writeable and executable was trying to prevent.
