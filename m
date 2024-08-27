From: "404Wolf" <404Wolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Tue, 27 Aug 2024 16:16:24 +0000
Message-ID: <334700.c2312997012@nixpkgs.nixlore.dev>
In-Reply-To: <334700@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#issuecomment-2312997012
X-GitHub-Login: 404Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @404Wolf, I think you're doing great so far, but I believe the package can still be improved further:
> 
>     * We don't need two `mkDerivation` since we can put everything in one
> 
>     * We don't need `writeShellApplication` anymore as we can just copy the script to the output
> 
>     * Use `finalAttrs` instead of `rec` (see [Documentation: guide for using `let in` vs `rec` vs `finalAttrs` #315337](https://github.com/NixOS/nixpkgs/issues/315337)).
> 
>     * Whenever we override a phase like `installPhase`, we should always add the `pre-` and `post-` hooks.
> 
>     * Contrary to my first suggestion, it's discouraged to set `phases` according to the [stdenv docs](https://github.com/NixOS/nixpkgs/blob/420d0cc6f27b2b7f117be67aa721dd7154ffb003/doc/stdenv/stdenv.chapter.md#phases-var-stdenv-phases) since it's easy to forget those that run important things.
> 
> 
> As such, here is what I think the derivation should look like:
> package.nix
> 
> Let me know what you think and if you have any questions regarding this, don't hesitate to ask.

I could be wrong, but I don't think that buildInputs are available at runtime; it didn't seem to work. I cleaned it up a bit by only using one `mkDerivation` though, and just manually append to the PATH instead of writeShellApplication, and by reusing the name. Let me know what you think. Thanks for looking it over :)
