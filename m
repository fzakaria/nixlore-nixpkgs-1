From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 22 Mar 2024 19:34:01 +0000
Message-ID: <293838.c2015780775@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2015780775
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Indeed all fetchers are underdocumented, and [the chapter about fetchers](https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fetchers) says nothing about meta attributes from src
> 
> well maybe they should

Then underdocumentation is not exactly a problem for using this or that attribute.

On the other hand, this is not the crux of matter: `src` should have a `meta.repositories` field.

> you seem to think that error is much more severe than it is.

You asked for an example of error, not for an example of catastrophe.

Nonetheless this error pointed out to something more promising.

> 
> > Is this an argument for progressive degradation and uselessness of meta (including to pinging maintainers that didn't touch their forks for years) or for tool-assisted sprints fixing this issue?
> 
> i'm sorry, how does adding more data to `meta` make it useless?

Let's get back to the paragraph:

- "the stability of metadata fields has never been an important priority in nixpkgs" - your words

This is an argument for what, exactly?
To me, it points to the need of improvement of a bad situation.
But the impression you transmitted was something like "don't worry, there is so much mess here that my code will not look so relevant".

> or would you rather i changed 10 thousand lines instead of 10? because that's what would be required if the field has no default.

The default of empty list was suggested, wasn't it? Indeed it was precisely what would happen in cases when `src` has no `meta.homepage` - with the small problem that, as you yourself said, a homepage is not the same thing as a repository.

This is a bit ironic relying on a homepage that sometimes-but-not-always is a repository in order to set the value of a repository that is not-always-but-sometimes a homepage.

Further, if I am correct on my suppositions, it would require less than a hundred lines of diff. And this being conservative: there are 40 directories called `pkgs/build-support/fetch*`. If each one has only 3 files each, and each one requiring one line of code, it would be 120 changes.

> 
> how is that relevant here?

I was talking about (an example of) metadata maintenance.
