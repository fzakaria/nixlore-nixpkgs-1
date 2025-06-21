From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sat, 21 Jun 2025 22:04:48 +0000
Message-ID: <417916.rc2160166765@nixpkgs.nixlore.dev>
In-Reply-To: <417916.patch.28f3b924036d@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.patch.28f3b924036d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160166765
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -221,35 +217,38 @@ jobs:
> [...]
> -                    }))
> +                  // Manage the labels
> +                  const after = Object.assign(
> +                    {},
> +                    before,
> +                    // Older eval runs produce an array of labels to set, which doesn't work with
> +                    // the new object-based approach. That's not a problem, because they have been
> +                    // set after that eval run already.

It took me a minute to realise the reason "that's not a problem" is because they should be present in the `before` object.

Would something like this be clearer?:

```suggestion
                    // Ignore 'evalLabels' if it's an array.
                    // This can happen for older eval runs, before we switched to objects.
                    // The old eval labels would have been set by the eval run,
                    // so now they'll be present in our 'before' object.
                    // TODO: simplify once old eval artifacts have expired.
```
