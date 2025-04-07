From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Mon, 07 Apr 2025 15:15:25 +0000
Message-ID: <395113.rc2031473807@nixpkgs.nixlore.dev>
In-Reply-To: <395113.rc2023199744@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.rc2023199744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2031473807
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

After some hours of diving into the actual numbers. My conclusion is that in practice this means we are very unlikely to detect performance regressions of less than 10% with this method.
We should either increase the `N` further (100 or even 200, i.e. 5 VMs * 4 cores * 9 threads = 180 chunks ) or use other statistical methods to reduce the noise from our data. (Going back to single core is not really an option)

I think the better approach would be to use the paired T-test, P-test using Raw Data: (Means we need to expose the raw numbers, NOT the consolidated means)
We cannot calculate the mean over all chunks. We should compare them pairwise. Then produce a one Sample t-test. For a final result.

See: https://docs.scipy.org/doc/scipy/reference/generated/scipy.stats.ttest_ind_from_stats.html#scipy.stats.ttest_ind_from_stats
This could give use something like:

```
t = 0.05  -> how big the difference between the "before" and "after" performance is. In this case almost NO difference.
p = 0.9 -> small difference observed is likely due to random chance.
```

We could still display the mean and sderr, but as said that wouldn't help us to detect changes in number of thunks less than ~10% because the noise in our dataset is too high.
