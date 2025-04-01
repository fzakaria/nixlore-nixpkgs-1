From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Tue, 01 Apr 2025 16:33:11 +0000
Message-ID: <395113.rc2023201366@nixpkgs.nixlore.dev>
In-Reply-To: <395113.patch.78e899234534@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.patch.78e899234534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2023201366
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -0,0 +1,118 @@
> [...]
> +
> +def calculate_percentage_change(before, after):
> +    """Calculate percentage change between before and after values."""
> +    if before == 0:
> +        return "∞" if after > 0 else "0%"
> +
> +    percent_change = ((after - before) / before) * 100
> +    return f"{percent_change:+.2f}%"

```suggestion
    return f"{percent_change:+.3f}%"
```
