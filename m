From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: "Official" Compilers Team
Date: Tue, 24 Sep 2024 16:34:26 +0000
Message-ID: <344078.c2371782997@nixpkgs.nixlore.dev>
In-Reply-To: <344078@nixpkgs.nixlore.dev>
References: <344078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344078#issuecomment-2371782997
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in here because of `compilers/dotnet`.  Which is not really a compiler.  It's a runtime, an sdk (which includes a few compilers), and some build-support stuff that should arguably be somewhere else (`pkgs/build-support/dotnet`?).

The compilers themselves are pretty self contained, so I don't usually have to do any work on them.  Most of the work is in build-support stuff.  For that, I quite often find myself referring to stdenv, and build-support for other languages/runtimes.  I think that's where I see the biggest opportunity for collaboration.

Some specific examples of things I probably should discuss with build-support maintainers:

- In dotnet, we have this `fetch-deps` thing, which fetches dependency hashes in an online environment.  This is mostly automatic, but I packaged something recently that also had npm dependencies, and needed to also run `prefetch-npm-deps`.  I glued it all together in the updateScript, but it got me thinking of ways to better declare and compose these sort of dependencies.

- In dotnet we have `buildDotnetModule`, which is the high-level way of building a derviation for a dotnet sdk project.  It's a wrapper around `stdenvNoCC`.  I've been trying to break this down into more easily composed pieces (hooks, etc), so that it's more practical to build dotnet stuff in a `stdenv.mkDerivation`.  In nixpkgs there are a wide variety of approaches to this sort of thing.

I've never run either of these things by maintainers of build-support for other languages, but I probably would if knew of an appropriate forum.  Perhaps one already exists?

So I can't say there's no need for a compilers team.  I'm curious about what sort of things are discussed on the "compilers team Matrix chat", and how busy it is.  I would be interested in being more looped in on `stdenv` and `build-support` architecture, but maybe that's off-topic for this issue?
