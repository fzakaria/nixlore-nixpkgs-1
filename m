From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add all aliases to all-packages
Date: Thu, 03 Oct 2024 11:30:45 +0000
Message-ID: <346020.c2391187838@nixpkgs.nixlore.dev>
In-Reply-To: <346020@nixpkgs.nixlore.dev>
References: <346020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346020#issuecomment-2391187838
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we doing this at all?

So, historically this was how the package-sets were exposed and apparently the aliases were kept up-to-date (and for hardened even in all-packages.nix[1]).

My personal preference is to have a simpler entry-point for kernels (from the beginning I found the `linuxKernel.kernels`/`linuxKernel.packages` thing awkward to use and remember) while being able to use `allowAliases = false;` for stuff that's truly deprecated[2] to catch eval errors in our CI early.

I won't die on this hill though, if I get overruled and we kill all aliases, I won't mind.

To reiterate, in the end I think the current situation is awkward and I think that either way is better.

[1] Which is part of what led me to this change: why aren't these hidden behind allowAliases even though it's the stuff way fewer people use.
[2] I'd argue it's not the case currently given that for each new kernel aliases are added to `aliases.nix`.

EDIT: I've seen that eval is broken, I don't think it's worth fixing until we've decided on what to do.
