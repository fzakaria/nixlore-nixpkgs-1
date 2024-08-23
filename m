From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Fri, 23 Aug 2024 19:07:46 +0000
Message-ID: <335666.c2307661083@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2307661083
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `flagsArray` ... visible in `postX`-hooks
> 
> I have some concerns over what the `flagsArray` pattern means for #296544 (example: use part of the cmake build phase and part of the pypa-build phase in the same derivation)

Do you mean whether `flagsArray` might leak into other phases, e.g. when calling them in post-hooks? The pattern we used so far is, that each hook creates a clean `local flagsArray=(...)` first, before using `concatTo`. So even if it was set before, it should not matter. So I think `flagsArray` is non-critical.

I will look into the default values thread above again to make sure that it's non-leaking, even in hooks, though.
