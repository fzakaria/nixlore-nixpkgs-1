From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 10:03:52 +0000
Message-ID: <317258.c2165195797@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2165195797
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it failing build for you too?
> 
> Seems this is because I disabled `fetchSubmodules`, and the patch is applied to a submodule. But just enabling `fetchSubmodules` clones a lot of unnecessary stuff that isn't used. Is it possible to fetch only that submodule?

Disabling `fetchSubmodules` is good.

Check if dependency doesn't exist already in nixpkgs. On existence, if necessary, override patch there. And use the Nix package. If it doesn't exist, you can package it as a Nix package and reference it as needed.

Also, consider adding `skia` to `passthru`. Such that, you can build/test in isolation.
