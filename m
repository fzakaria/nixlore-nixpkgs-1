From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/fetchpijul: Add cacert dependency, set impureEnvVars, and enable strictDeps
Date: Thu, 07 Dec 2023 05:59:01 +0000
Message-ID: <272520.c1844635931@nixpkgs.nixlore.dev>
In-Reply-To: <272520@nixpkgs.nixlore.dev>
References: <272520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272520#issuecomment-1844635931
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also added `strictDeps = true` so that pijul doesn't need to be fetched when using sources obtained with `fetchpijul`.
> 
> 
> 
> Why was that the case before? This is unexpected to me.

Pijul is a build-time dependency and without `strictDeps` we don't differentiate between build- and run-time dependencies so anything that references a derivation produced with `fetchpijul` depends on `pijul` at "runtime". 
There's no runtime per se with sources, but you get what I mean, it could be that you already have the source fetched but nix will still fetch `pijul` when you try to use said source because it depends on it at runtime. 

And if you're asking why it wasn't enabled before - I didn't know about it and none of the reviewers told me about it 😄
