From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Sun, 28 Jul 2024 15:29:08 +0000
Message-ID: <326819.rc1694269862@nixpkgs.nixlore.dev>
In-Reply-To: <326819.patch.5ce990eb576e@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev> <326819.patch.5ce990eb576e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#discussion_r1694269862
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1538,6 +1538,16 @@ Adds the `-fPIE` compiler and `-pie` linker options. Position Independent Execut
>  Static libraries need to be compiled with `-fPIE` so that executables can link them in with the `-pie` linker option.
>  If the libraries lack `-fPIE`, you will get the error `recompile with -fPIE`.
>  
> +#### `shadowstack` {#shadowstack}
> +
> +Adds the `-fcf-protection=return` compiler option. This enables the Shadow Stack feature supported by some newer processors, which maintains a user-inaccessible copy of the program's stack containing only return-addresses. When returning from a function, the processor compares the return-address value on the two stacks and throws an error if they do not match, considering it a sign of corruption and possible tampering. This should significantly increase the difficulty of ROP attacks.
> +
> +For the Shadow Stack to be enabled at runtime, all code linked into a process must be built with Shadow Stack enabled, so this is probably only useful to enable on a wide-scale, so that all of a packages dependencies also have the feature enabled.

(Extremely pedantic) nit: “wide scale”.
