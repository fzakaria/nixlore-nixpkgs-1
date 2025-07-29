From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gd: clean up; lib/licenses: add GD License
Date: Tue, 29 Jul 2025 13:51:28 +0000
Message-ID: <391525.c3132630580@nixpkgs.nixlore.dev>
In-Reply-To: <391525@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525#issuecomment-3132630580
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Build with `fontconfig` irrespective of `withXorg`, as it has no dependency on X,
> 
> > Including fontconfig irrespective of the withXorg argument is necessary to build a number of packages generating documentation with Doxygen like wayland in an X‐less environment. If anyone really needs GD without fontconfig, they can still set the argument to null.
> 
> Would be nice for the appropriate commit message to contain this rationale.

I reworded the commit message:

```
gd: build against fontconfig unconditionally

fontconfig support does not depend on X and enabling it irrespective of
the withXorg argument is necessary to build a number of packages
generating documentation with Doxygen, including wayland, in an X‐less
environment.

The package can still be built without fontconfig support if needed by
setting the fontconfig argument to null.
```
