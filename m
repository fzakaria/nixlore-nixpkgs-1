From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: jemalloc
Date: Wed, 26 Feb 2025 11:28:52 +0000
Message-ID: <380852.c2684693424@nixpkgs.nixlore.dev>
In-Reply-To: <380852@nixpkgs.nixlore.dev>
References: <380852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380852#issuecomment-2684693424
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is particularly relevant because jemalloc ends up in the minimal installation ISO.
> 
> I'm mostly asking out of interest: the motivation here is most notably a reproducible minimal ISO?
> 
> While jemalloc is sufficiently small to just turn off parallelism, there are quite a lot of packages where I'd have strong reservations to do that.

The minimal ISO is just the start, I definitely think we should proceed to make any binaries we build and ship reproducible.

I agree we should decide case-by-case whether 'just turning off parallelism' is the right solution, though. I *think* it should be possible for packages to be reproducible even with parallel building turned on. In this case, since it's a reasonably small package, and not actively maintained, disabling parallel building seemed like a fine (if a bit crude) solution to me.
