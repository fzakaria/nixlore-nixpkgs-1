From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.simplekv: Improperly adds pytestCheckHook to dependencies
Date: Mon, 03 Mar 2025 16:08:36 +0000
Message-ID: <382050.c2694878935@nixpkgs.nixlore.dev>
In-Reply-To: <382050@nixpkgs.nixlore.dev>
References: <382050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382050#issuecomment-2694878935
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry - I'd put this off to reply after work one way and then completely forgot to do so. 

I think the thing I want is grouped dependencies for each backend, which `passthru.optional-dependencies` does not offer. I think exposing the dependencies there is a bit confusing, since you can do the exact same thing with just `python3.withPackages (ps: [ ps.simplekv ps.dulwich ])` and this seems closer to what a python developer would expect. In fact, it is even more verbose in the `passthru.optional-dependencies` approach (`python3.withPackages (ps: [ ps.simplekv ps.simplekv.optional-dependencies.dulwich ])`, which I suppose does clarify *why* you want it (i.e. for which package it exists in your inputs) but does nothing to say which backend or part of that python library it is for (and it gets worse as you add more dependencies for a backend, as there's no clarity that they're unified).

These critiques are soft ones, but it seems redundant. If I get around to fixing this soon, I'll do what feels most natural as I get to it.
