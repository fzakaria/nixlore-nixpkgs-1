From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] treewide: pin zig package in top-level instead of the function
Date: Tue, 30 Apr 2024 05:04:36 +0000
Message-ID: <307268.c2084388015@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268#issuecomment-2084388015
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Short question: will we have things like `callPackage ... { gtk = gtk4; }`?

I don't think so. GTK3 and GTK4 are basically different softwares that share a common repo, like Python 2 (abandonware) and 3.

Usually a project needs to keep some abstraction layer in order to support different versions of GTK, and rarely it is possible to compile something which supports both at runtime. It is more typical to have `gtk3,gtk4` as build inputs and use some selector like `gtkVersion ? "3"`.

> 
> -----
> 
> I find you to be much more adventurous than most of us in dealing with such issues. 

Thanks! 
This is a bug and a feature!

> At present, I even doubt if there is a complete consensus on "keep overriding interface", especially in practice. 

With Emacs we used some guards in order to warn users about deprecated and renamed parameters.
Hey, the NixOS module system is full of backward-compatibility layers.

And the same `by-name` hierarchy you cited strives to keep the overriding interface.

Also, the override interface was cited not a long time ago: https://github.com/NixOS/nixpkgs/pull/300468#issuecomment-2033046573

So I believe that consistency in the names of inputs is a desirable outcome. The whole system is directed towards it.

> Can we open an issue first

If the technical arguments given above can't overcome your inertia, what else can?
An issue?
An RFC?
Or maybe an assembly?

----------

> nixos-search and some lsps do not indicate exactly how they are called. 

is this a bug or a feature?

> And all-package.nix is becoming fat and annoying, as by-name is already actively avoiding it.

Yes, and in the foreseeable future this  shortcomings will be dealt by `by-name` too.

> Isn’t it said that zig “breaks often”? 

Yes, and we took some actions in order to deal with upstreams that did not catch the memos - as  we typically do with everything else in Nixpkgs.

> Do we really need to take so much care (they can still do if we don't)

"so much"? It is at most seven lines per package, most of them even less.

Also,  I am doing this right away here by my own free will, doing that work in advance. Why are you scorning the work I did?

 > I even doubt whether there are really more than 3 such users?

What is the threshold to overcome that inertia argument? Four? Ten? Maybe a hundred?

P.S.: this is the second time an accepted RFC is treated as nothing.
