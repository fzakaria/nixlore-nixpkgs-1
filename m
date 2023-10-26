From: "ejgallego" <ejgallego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-lsp: 0.1.7 -> 0.1.8
Date: Thu, 26 Oct 2023 15:09:10 +0000
Message-ID: <263435.c1781320401@nixpkgs.nixlore.dev>
In-Reply-To: <263435@nixpkgs.nixlore.dev>
References: <263435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263435#issuecomment-1781320401
X-GitHub-Login: ejgallego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do these bug fixes correspond to simple patches?

Yes, for 8.17 / 8.18 is a single patch, for 8.16 we need two patches.

> Because one easy way to do that would be to add them as patches to the Coq derivation directly (if other maintainers, such as @vbgl agrees).

I don't see any downside to that, the patch is pretty straightforward, correcting a few places where exceptions should have not been absorbed. This patch is needed for all interfaces + tactician, without it most interfaces crash the moment to press "Interrupt" while you are using some of the affected tactics. (coq-lsp doesn't crash, but wrongly believes the tactic failed, whereas it was just interrupted)

Happy to go this way, that's the patch https://github.com/coq/coq/pull/17638

Another option is to release 8.17.2 and 8.18.1 .

> Alternatively, if only coq-lsp needs these patches, but coq-lsp built with a patched Coq would still be able to load libraries built with an unpatched Coq, we could specifically override the Coq dependency in the coq-lsp derivation (which means that people using coq-lsp would build / download two versions of Coq instead of just one...).

The patches shouldn't affect that capability to load libraries, but indeed it would be safer to rebuild the libs with the new coq. How does that work tho? In the sense that imagine we have two derivations that take coq as an input, let's say `math-comp` and `coq-lsp`.

It is allowed for the inputs to differ?
