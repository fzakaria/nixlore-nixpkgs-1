From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Thu, 10 Jul 2025 10:31:11 +0000
Message-ID: <395113.rc2197314358@nixpkgs.nixlore.dev>
In-Reply-To: <395113.rc2023199744@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.rc2023199744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2197314358
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -0,0 +1,118 @@
> [...]
> +import json
> +import os
> +from pathlib import Path
> +
> +def format_number(value):
> +    """Format numbers in a readable way, handling scientific notation."""
> +    if isinstance(value, float):
> +        # Handle scientific notation

Past evaluation stats aren't even that usable. The standard deviation I think we should compare to is that of many runs of the same commit on the given GHA hardware.
A standard deviation over recent history could be an interesting factoid, but that is not useful for evaluating the performance of a change either, because the baseline should be _no change_, not _arbitrary change_.

Furthermore, this kind of analysis only really applies to the independent stochastic stat that is CPU time.
Some other stats, like the GC ones may be non-deterministic because of the conservative GC (and possibly because of interactions between incrementality and timing, but I'd have to confirm). We can't assume independence there, and the massive 16MB rounding error on `heapSize` has the potential to make subtle changes seem impossibly bad.
Other stats, like function calls, are not probabilistic at all, since we don't have speculative execution or other probabilistic or non-deterministic phenomena affecting them.
