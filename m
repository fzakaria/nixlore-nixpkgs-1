From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Mon, 07 Apr 2025 21:07:29 +0000
Message-ID: <395113.rc2032010543@nixpkgs.nixlore.dev>
In-Reply-To: <395113.rc2023199744@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.rc2023199744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2032010543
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

Yes. Thats what i meant. We should also make Sure that the chunks contain the exact same packages. Otherwise we cant compare them pairwise. Makes Sense for changes in lib functions or some build-helpers. But Not while adding packages, that would distort the chunks and is probably very hard to handle
