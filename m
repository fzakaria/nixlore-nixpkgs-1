From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: make deriv options overridable attributes
Date: Sat, 08 Jun 2024 13:31:06 +0000
Message-ID: <317746.c2156038373@nixpkgs.nixlore.dev>
In-Reply-To: <317746@nixpkgs.nixlore.dev>
References: <317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317746#issuecomment-2156038373
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Feels like we want the opposite for these values, right? Definitely trigger a rebuild--that's kinda the point. Fundamentally different derivation.
> 
> I think it's for cases with `.pkgs` style sets, so as not to cause havoc. In the case if it's referenced inside mkDerivation it will re-build correctly.

That's a totally fair point!

Re the assertions sprinkled throughout: I've kept them close to the point of use so they don't trip people up who want to override them, e.g.:

https://github.com/NixOS/nixpkgs/blob/1acef6e636e4111933dfd0213ee20ffaafe997c7/pkgs/development/compilers/sbcl/default.nix#L86-L93

I thought this would strike a nice balance between failing loud, but leaving the ultimate decision with the user. I like the idea of leaving the user in charge if they insist on using incompatible flags, e.g. to test a build which does in fact support that combination. What do you think?

Re the derivation: I think I see why you prefer passthru. I realize I see derivations as more bespoke and case-by-case, where `mkDerivation` (and on a lower level `stdenv`) is just a framework _on top_ of which you build your derivation. I also thought that any value stored as a direct property on the derivation itself (i.e. passed as a env to the builder) would also be available after an `import my-derivation.drvPath`, which was already abstruse enough but also turns out to be entirely wrong. So there goes that.

I guess all I have to go off of is a "feeling" that it's nice to have the flags which control the build process live directly on the derivation rather than incidentally in an `override` tacked on to the object which represents the derivation. It's a very weak intuition so I'm happy to go your way!
