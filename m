From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Tue, 07 Jan 2025 19:04:28 +0000
Message-ID: <371337.c2576025700@nixpkgs.nixlore.dev>
In-Reply-To: <371337@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#issuecomment-2576025700
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with `__structuredAttrs`, the `$outputs` associative-array is unordered, so `${outputs[0]}` might not be the "default" output.
> [..]
> it does seem like the output order is significant. Therefore it seems like an oversight in `structuredAttrs` that the order is not preserved 🤔
> [..]
> I've solved this by passing in the "default" output name using `replaceVars`. I'd rather find a neater way, but at least the new tests are passing now.

So the problem here seems to be that bash associative arrays are hash-ordered and thus the order is not preserved.

attrs.json should have the same information with the right order. Not sure how to best access this, yet. It'd seem possibly useful to have stdenv set a variable to point at the default output, even for structuredAttrs. But I'm not sure whether we can use `jq` in stdenv, probably not.

But you should be able to use it here, I guess. Extract outputs with jq for structuredAttrs, then take the first. Might not actually end up nicer than what you have right now, though :D
