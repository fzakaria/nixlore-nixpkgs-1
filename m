From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 15 Jul 2025 12:53:11 +0000
Message-ID: <425191.c3073485223@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3073485223
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One issue with this proposal is it makes it impossible for the override to explicitly _not_ include `"."` in the list.

I thought about this, too, but consider:
- you can always set `enableTestPaths = [ something ]` without refering to `prev` for a full override without considering previous layers.
- if you actually want to disable some stuff, the various `disableXX` attrs are probably much better. It's rarely a good idea to say "I only want to build X" in an overlay... because it suffers from the same problems as "not considering previous overlay". What if the source changes and adds some new tests - you'd silently ignore those, too. By making more explicit *what* you ignore, you'd be composing *with the evolution of the source over time* better, I'd say.
