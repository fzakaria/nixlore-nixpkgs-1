From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Thu, 10 Jul 2025 10:40:36 +0000
Message-ID: <395113.rc2197336057@nixpkgs.nixlore.dev>
In-Reply-To: <395113.rc2023199744@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.rc2023199744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2197336057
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

Unless I'm completely misread the scripts, I'd suggest the following:
- Drop the t and p values from the table for now
- Measure and store stats by evaluating the same hardcoded commit on CI. Check if it correlates with time of day and/or day of week. (If so, we'd have to adjust our use of data from a different time of day)
- Only provide t and p values where the variance makes sense - that is to say: time stats
