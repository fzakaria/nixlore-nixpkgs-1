From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiProlog: 9.2.5 -> 9.2.6, update dependencies
Date: Fri, 26 Jul 2024 08:59:06 +0000
Message-ID: <329891.c2252286529@nixpkgs.nixlore.dev>
In-Reply-To: <329891@nixpkgs.nixlore.dev>
References: <329891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329891#issuecomment-2252286529
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @meditans , thanks for your review!
I'm also using sweep, and I never had to add emacs to the dependencies to do so. Why is this necessary? And if it is necessary, shouldn't we have a `withEmacs`?
The other elements in your extraLibraries are now present in the various withXyz flags.

I won't die on this hill but having an attribute to inject arbitrary dependencies does not seem like the right thing to do at all.  Especially because there already is a mechanism for that. If you want to do arbitrary dependency changes you can always do something like
`swiProlog.overrideAttrs { buildInputs = swiProlog.buildInputs ++ [cowsay]; }`.

The problem I see is that it means that apparently there's features in SWI-Prolog that we just won't let people use unless they know the magic set of dependencies that turns them on. In my opinion, one of the reasons for packaging software is so that people don't have to know this.

> The point is that we can't know

But surely we can? The set of dependencies that the SWI-Prolog build could potentially use is limited. We know it is not actually going to use cowsay even if we provide it as an extra dependency. So it's just a matter of making sure there's options for all the dependencies it could use.
