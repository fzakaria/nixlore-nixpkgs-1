From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring all packaging layers into a single fixpoint
Date: Mon, 22 Sep 2025 11:06:28 +0000
Message-ID: <273815.c3318275807@nixpkgs.nixlore.dev>
In-Reply-To: <273815@nixpkgs.nixlore.dev>
References: <273815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-3318275807
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that fixpoints and laziness are a dangerous substance which closes many inspection-visualization-diffing-debugging opportunities, compared to a very dumb but static:

You could feed it empty data and still get a bunch of static info out. Bringing things into scope by means of a function doesn't have to be a problem.
Meanwhile adding another layer of interpretation (of data this time) adds overhead to an already not super fast system.

> wdym by a "flat scope"?

By flat I meant a single attrset where all (or most) attributes are an individual package.

> we'd have a `pythonPackages` "domain"

I intentionally called it `pythonPkgs` to make it distinct, but I'll leave that up to you and other python maintainers. I suppose `pythonPackages` being Python 2.7 basically means it's up for grabs for this kind of purpose?

This may already be possible today by putting things like `pythonPkgs`/`pythonPackages` in the scope, although I suppose it might be "too breaking", and a clean slate-ish migration to a new style of package definition can be helpful in that regard.

> if the PR is merged, unblock us

Please play around with it. If you can confirm that it helps, that would mean a lot to validate it.
I have approached it as a design cleanup, based on real issues that I know it solves, but I don't know the extent.
Also it can not be a one-person change project anyway. That'd be bad for various reasons.
