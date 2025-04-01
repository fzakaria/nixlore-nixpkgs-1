From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Tue, 01 Apr 2025 16:39:22 +0000
Message-ID: <395113.rc2023209722@nixpkgs.nixlore.dev>
In-Reply-To: <395113.patch.78e899234534@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.patch.78e899234534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2023209722
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -0,0 +1,118 @@
> [...]
> +        print(f"Error: Could not find stats.json in the directory: {e}")
> +        exit(1)
> +    except json.JSONDecodeError as e:
> +        print(f"Error: Invalid JSON format in stats files: {e}")
> +        exit(1)
> +
> +    # Create markdown table
> +    markdown = "# Performance Metrics Comparison\n\n"

Not a great title, and not really a responsibility of this script.
Context is easy to add in the caller. This only needs to return a table, and it's more useful that way.

```suggestion
```
