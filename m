From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools, thrift: Fix setuptools to give thrift python 3.12 support
Date: Fri, 19 Jul 2024 13:37:23 +0000
Message-ID: <328415.c2239203024@nixpkgs.nixlore.dev>
In-Reply-To: <328415@nixpkgs.nixlore.dev>
References: <328415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328415#issuecomment-2239203024
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I forgot that in #326321 we discovered that you can hold `setuptools` in such a way that it tries to do `import distutils`. We shouldn’t break `setuptools` itself and it depends on `import distutils` in some circumstances.
> 
> Are you worried about it breaking due to incompatible versions? I doubt that would happen as the distutils code probably doesn't change.
> 
> > On the other hand, this PR makes our behaviour in line with pretty much every other distribution of Python 3.12 out there, which has its own merits.
> 
> Not really. There are probably many packages that indirectly depend on setuptools but don't import it because they use e.g. poetry instead. Those shouldn't be able to use distutils either.

But that is the behavior in a normal python setup. If you have `setuptools` installed you can also import `distutils`.
