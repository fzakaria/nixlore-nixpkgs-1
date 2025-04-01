From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Tue, 01 Apr 2025 16:31:59 +0000
Message-ID: <395113.rc2023199744@nixpkgs.nixlore.dev>
In-Reply-To: <395113.patch.78e899234534@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.patch.78e899234534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2023199744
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

A number of "stats" are accurate counts with accurate differences, so I'd like to just preserve the number.
This way, readers can aggregate the original counts into multi-way comparisons. (I have done so in the past)
