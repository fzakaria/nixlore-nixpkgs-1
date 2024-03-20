From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 20 Mar 2024 22:05:21 +0000
Message-ID: <293838.c2010725841@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2010725841
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > any derivation can have a meta.homepage attribute. src is a derivation.
> 
> Hum... I believe this is not necessarily true. It's not unusual to point to local files as `src` in Nix expressions. It happens all the time with parameterized files (just `rg substituteAll`). And `meta` makes no sense for a local file. Further, being pedantic, derivations as defined by [Nix language manual](https://nixos.org/manual/nix/stable/language/derivations.html) have only three required attrs: name, system and builder.

yes, but if you look at the code i wrote, you'll notice it checks whether `src.meta.repository` exists before adding it as a fallback.  the derivation could be missing `src` entirely and it would still work fine.

not everything will have a `src.meta.homepage` field, but my point is, if `src.meta.homepage` exists, it has a well-defined meaning.

> Nonetheless, it is better to not "try to be smart".

citation needed

also, making a value default to another value is extremely common throughout all of programming.

> It is more reliable to let the package writers to populate the `meta.repository` field with such typical `meta.repository = src.meta.homepage` snippets instead of introducing complexity at the core of Nixpkgs and being hit by a clash of planets years later (like _a transient value only reachable by ofborg-eval recursing for derivations_).

any change has the potential to cause issues down the line.  but you know what we do? *we fix those issues*.

i put a lot of work into those two lines of code and considered a lot of factors, down to stuff like making sure the error message you got when typing `meta.repository` on a package with the field unset actually points to the right piece of code.

also, the stability of metadata fields has never been an important priority in nixpkgs, which i can tell because i've found a large number of obviously invalid urls just sitting around.
