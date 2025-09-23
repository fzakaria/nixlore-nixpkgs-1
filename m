From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 23 Sep 2025 20:28:26 +0000
Message-ID: <421125.c3325437227@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3325437227
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am very sceptical that just adding computed values to meta based on already available information is worth it. In effect, the change presented here could be replaced by a lib.guessPackageUrl function. There is also no way to distinguish between manually entered or confirmed pUrls and automatically inferred ones.
> 
> meta.mainProgramm is also a computed value and overwritten on demand.
> 
> Even if we moved this to a lib function, we would still need to maintain some meta attributes to overwrite some information. This could result in a very similar structure which is just blank by default and is only populated by using the lib function. Not sure if this would be a net positive change.

lib.guessPackageUrl may work inside nix, but not outside. All tools around the nix eco system expect that drv.meta exists.

@tomberek @oneingan @RossComputerGuy @SuperSandro2000 can you please make a concrete proposal? Otherwise i'm puzzled how to continue here.

In general we talk about 1% of additional memory, 10MB absolute, do we need to discuss on this level? What is the way forward, do you think we can get this in for 25.11?
