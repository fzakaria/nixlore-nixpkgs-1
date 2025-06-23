From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Mon, 23 Jun 2025 18:21:42 +0000
Message-ID: <418547.c2997475002@nixpkgs.nixlore.dev>
In-Reply-To: <418547@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#issuecomment-2997475002
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New error!
> 
> ```
> Ran: 16 tests in: 0.71 seconds.
> OK
> File "dune", lines 1-8, characters 0-199:
> 1 | (mdx
> 2 |  (enabled_if
> 3 |   (and
> 4 |    %{lib-available:z3}
> 5 |    (not %{lib-available:alt-ergo-lib})
> 6 |    (not %{lib-available:bitwuzla-cxx})
> 7 |    (not %{lib-available:colibri2.core})
> 8 |    (not %{lib-available:cvc5}))))
> (cd _build/default && ./mdx_gen.bc.exe README.md) > _build/default/.mdx/README.md.corrected
> Got an error while evaluating:
> ---
> let stats = Z3.get_statistics solver;;
> ---
> Line 1, characters 13-30:
> Error: Unbound value Z3.get_statistics
> File "doc/dune", lines 4-15, characters 0-288:
>  4 | (mdx
>  5 |  (deps
>  6 |   (source_tree examples)
> ....
> 13 |    (not %{lib-available:colibri2.core})
> 14 |    (not %{lib-available:cvc5})))
> 15 |  (files :standard - *.mld))
> (cd _build/default/doc && ./mdx_gen.bc.exe index.mld) > _build/default/doc/.mdx/index.mld.corrected
> Got an error while evaluating:
> ---
> Z3.get_statistics solver
> ---
> ```
> 
> Is this an incompatibility between z3 and smtml tests?

Darwin fails with this error. For my uses I only need it to work on Linux so I am okay with marking it broken on Darwin.
