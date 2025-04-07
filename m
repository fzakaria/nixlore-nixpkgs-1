From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Mon, 07 Apr 2025 12:59:45 +0000
Message-ID: <395113.rc2031190958@nixpkgs.nixlore.dev>
In-Reply-To: <395113.rc2023199744@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.rc2023199744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2031190958
X-GitHub-Login: hsjobeki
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

This is not true anymore. But i think you are right regarding the format.

Previously we used single core evaluation, which yields the exact number of thunks.

Now we split evaluation into 36 chunks. This means it is not guaranteed that every thunk is counted once. Because there is some overlap now, and the overlap may also change depending on the PR.

So the way that i agreed with @infinisil now is that we display the raw numbers, but treat them as statistical numbers and add the standard error i.e number of chunks `13193 ± 21` ->  `+Δ5.1% ± 0.2 %`  `N=36`
with `sderr = σ / √N` (How confident we are in the delta)
