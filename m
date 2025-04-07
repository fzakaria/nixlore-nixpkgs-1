From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Mon, 07 Apr 2025 20:49:13 +0000
Message-ID: <395113.rc2031988535@nixpkgs.nixlore.dev>
In-Reply-To: <395113.rc2023199744@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.rc2023199744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2031988535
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

> Now we split evaluation into 36 chunks.

Surely if the set of packages remains the same, these chunks are decided deterministically?
For cases where performance matters, that's generally the case, i.e. changes to implementations, not additions or removals.

But yes, when the chunking is different, the comparison could be very distorted, and I would consider hiding the stats entirely when that's the case.

Tbh, I have little interest in these stats if they're going to be as distorted as you suggest. A dedicated benchmark job may make more sense then; certainly for NixOS or the module system. I don't know what we should do about performance of the package set, which is relevant for changes to `mkDerivation` and other frequently used Nixpkgs functions. A representative, fixed sampling of the package set?
