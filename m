From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Fri, 05 Jul 2024 09:12:55 +0000
Message-ID: <310373.c2210506933@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2210506933
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The `finalAttrs` pattern in fact makes it easier to override `src`, as you _may_ only need to set `outputHash`:
> > ```nix
> > packageName.overrideAttrs (oldAttrs: {
> >   version = "0.1.1";
> > 
> >   src = oldAttrs.src.overrideAttrs {
> >     outputHash = "...";
> >   };
> > })
> > ```
> >   
> > Without `finalAttrs`, you'd still need to set `src`, and more verbosely at that:
> > ```nix
> > packageName.overrideAttrs (oldAttrs: {
> >   version = "0.1.1";
> > 
> >   src = fetchFromGitHub {
> >     repo = "...";
> >     owner = "...";
> >     rev = "...";
> >     hash = "...";
> >   };
> > })
> > ```
> 
> Quoted from @eclairevoyant, original link [#293452 (comment)](https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1979152319)
> 
> So it's still simpler to use `finalAttrs.version`.

It almost got me[^1], but yes, this do work as intended and can simplify the overriding code, as long as you already known this issue and check all usages of `finalAttrs` in that derivation.

However, the main point in the issue title still stands. It's introducing a trap when under-overriding `hash` causes a silent reuse of wrong FOD. Changing `src` without explicitly overriding it can be surprising for `.overrideAttrs`. I only expect `.override` to have this kind of complex dependent logic.

> > This isn't caused nor exacerbated by `finalAttrs` at all. If you override `version` and not `src`, even without `finalAttrs`, you'll also silently use the existing sources. That's just how FODs work.

As a `overrideAttrs` user for applying patches rather than upgrading/downgrading, it is exacerbated. By not using `finalAttrs`, overriding `version` overrides `version`, overriding `src` overrides `src`, and users can opt-in to override both if they want. That's literal semantics. By using `finalAttrs.{pname,version}`, overriding `version` automatically but partially override `src`, and now both users expecting an old src (want to patch) and users expecting a new src (want to upgrade/downgrade) are forced to write `src = `. If they missed it, building succeeds without error (even patches are correctly applied!) this time and breaks on the next GC.

[^1]: I thought `package.overrideAttrs (oldAttrs: { version = ".."; src = oldAttrs.src.overrideAttrs { outputHash = ".."; }; })` would use the new hash and the old version, because `oldAttrs.src` is the old attribute. Well, that's not the case. `oldAttrs.src` IS the old attribute, but its definition is recursively referencing `finalAttrs.version`, which correctly picks up the new overridden version.
