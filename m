From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Tue, 11 Aug 2026 20:06:28 +0000
Message-ID: <401565.c5258245591@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-5258245591
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as someone who _really_ loves writing `nix` code i have to take a step back and say that some of the examples in this issue seem like they aren't as helpful as intended... if we find ourselves inventing basically a dsl inside a dsl we've lost the plot at some point

`libconfuse` is a difficult format to make work generally with `nix` lang, so we really need to pay attention to @jfly when he says:

> I'd make a distinction between the "data format" (libconfuse) and the "underlying software" (postsrsd and others).

**yes**, that ☝️

recently i needed to do some modelling of software which reads `libconfuse` files, so i came up with [this](https://github.com/finix-community/finix/blob/412e4042c6902ad47d113a2b1cae69d2ec2827ca/modules/finit/format.nix) as a very simple `libconfuse` based format - it allows you to pass `sections`, a list of sections which should render their section type+name

this format isn't perfect, but it is a good compromise that can cover a good number of potential uses

if anyone is interested in this format i would love to see it upstreamed... just let me know and i'd be happy to make a PR
