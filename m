From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix Darwin builds
Date: Tue, 02 Jul 2024 22:28:52 +0000
Message-ID: <324137.c2204568195@nixpkgs.nixlore.dev>
In-Reply-To: <324137@nixpkgs.nixlore.dev>
References: <324137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324137#issuecomment-2204568195
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for chiming in on this, @paparodeo, could `-std=c++14` also be passed in `makeFlags`?
> 
> `makeFlags = lib.optionals stdenv.cc.isClang [ "CXXFLAGS=-std=c++14" ];`
> 
> If so, I have a slight preference for that over patching the Makefile.

no, because it will override the already set flags in the Makefile, unfortunately. the configure.in uses CXXFLAGS rather than AM_CXXFLAGS which prevents a bunch of common overrides from working. eg: passing `CXXFLAGS=-std=c++14` in the env or configureFlags, or trying to override using buildFlags/makeFlags so we're stuck with patching the Makefile.
