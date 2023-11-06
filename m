From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.parity70: mark non-free
Date: Mon, 06 Nov 2023 23:08:05 +0000
Message-ID: <265873.c1797006176@nixpkgs.nixlore.dev>
In-Reply-To: <265873@nixpkgs.nixlore.dev>
References: <265873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265873#issuecomment-1797006176
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Gut feels: free, as in it doesn't restrict who can use it. It does require contribution back under certain circumstances such as AGPL. Worth dinging some other folks and getting their opinions as well. @ghuntley
> 
> > Well, it's a "free for open source or personal use" license as it seems to me. If you share your work, you can do anything. If GPL is free with conditions (provide source code if you distribute or build upon), then this should probably be a free license too. @vikanezrimaya

It's not like the AGPL or GPL, for Debian's reasons.

> On a more practical side of this PR, afaik the free marking was mainly introduced as a way to identified things that could be built by hydra and distributed by NixOS. AFAIK, not a lawyer, everything built by hydra would, by virtue of being part of nixpkgs repo, already satisfy the contribution requirement. Marking this as false would stop hydra from building those packages which is something I would prefer to avoid.

We have two different markings, `unfree` and `redistributable`.  IIRC, Hydra currently doesn't build anything unfree, but there's been talk for a long time of having it build unfree but redistributable software.  There are other licenses in Nixpkgs that are unfree but redistributable, even though that means they're currently not build by Hydra but probably could be.  There's no reason to treat this one differently.

Also, there are no packages in Nixpkgs using this license.  It will make zero difference to packages built on Hydra.  There's a good chance Hydra will be building unfree but redistributable packages anyway before the first package using this license even shows up.
