From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Mon, 02 Jun 2025 15:12:30 +0000
Message-ID: <412068.rc2121462607@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2121397729@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2121397729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2121462607
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/dismissed-review.yml b/.github/workflows/dismissed-review.yml
> @@ -0,0 +1,30 @@
> [...]
> +          script: |
> +            await github.graphql(`mutation($node_id:ID!) {
> +              minimizeComment(input: {
> +                classifier: RESOLVED,
> +                subjectId: $node_id
> +              })
> +              { clientMutationId }
> +            }`, { node_id: context.payload.review.node_id })

Did so in #413256.
