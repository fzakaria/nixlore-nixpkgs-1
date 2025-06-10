From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 13:41:00 +0000
Message-ID: <415259.rc2137939214@nixpkgs.nixlore.dev>
In-Reply-To: <415259.rc2137876386@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.rc2137876386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2137939214
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/dismissed-review.yml b/.github/workflows/dismissed-review.yml
> @@ -0,0 +1,55 @@
> [...]
> +on:
> +  workflow_run:
> +    workflows:
> +      - Review dismissed
> +    types: [completed]
> +
> +concurrency:
> +  group: ${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref }}

Ah, right. So I first developed this branch on top of #415006. In that PR, I change all of those strings and remove the `github.run_id` part. Reasons for both are described in https://github.com/NixOS/nixpkgs/pull/414800#discussion_r2135581168.

TLDR: The `||` part only triggers when we run a workflow for `push` events and most workflows just have them for consistency and to avoid copy&paste mistakes.

Edit: I will add the `github.run_id` here again and remove it in #415006 with the others (that one will surely merge later than this).
