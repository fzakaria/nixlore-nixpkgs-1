From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] postgresql: provide PL/Perl, PL/Python and PL/Tcl as packages
Date: Tue, 11 Mar 2025 16:10:47 +0000
Message-ID: <385859.c2714921790@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859#issuecomment-2714921790
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can easily build postgres with tcl/python/perl support by default given the closure-size overhead is rather small (and at least python/perl are on most systems anyways). 

I agree here.

> Now, wouldn't it be easier to give the wrapper the ability to not only add postgresql extensions to its env, but also tcl/perl/python packages? E.g.
> [...]
> and let `postgresql.withPackages` be a wrapper for this (I'd argue that this is still what you want in most cases

The one thing you can't do easily with your approach: Get rid of PL/Python and PL/Perl. At least not without rebuilding. That's the cool thing about my approach: Everything is built, but you still have a choice!

This is something that people might want to be able to do. I certainly don't want to ship PL/Perl, when I don't need it.

> I'm wondering if this is a little simpler than splitting the pl* part into their own outputs and then "re-importing" this via the extension loading wrapper.

It would probably turn out simpler, although I find the split not too bad. But I might be biased, just having written the code. Not sure how my future self would think about it in 6 months ;)
