From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Mon, 22 Jul 2024 13:53:31 +0000
Message-ID: <310373.c2243022308@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2243022308
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This isn't caused nor exacerbated by `finalAttrs` at all. If you override `version` and not `src`, even without `finalAttrs`, you'll also silently use the existing sources. That's just how FODs work.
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
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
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

How does this work when using `srcs` as opposed to `src`?
