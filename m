From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 17:42:54 +0000
Message-ID: <412068.rc2116329928@nixpkgs.nixlore.dev>
In-Reply-To: <412068@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116329928
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,26 @@
> [...]
> +          script: |
> +            await github.graphql(`mutation($node_id:ID!) {
> +              minimizeComment(input: {
> +                classifier: RESOLVED,
> +                subjectId: $node_id
> +              })
> +              { clientMutationId }
> +            }`, { node_id: context.payload.review.node_id })

Does this actually need JS? Would the workflow be any more efficient by using the `gh` CLI tool to send the request instead?

```yml
- env:
    node_id: ${{ github.event.review.node_id }}
  run: |
    gh api graphql -F node_id="$node_id" -f query='
      mutation($node_id:ID!) {
        minimizeComment(input: {
          classifier: RESOLVED,
          subjectId: $node_id
        })
        { clientMutationId }
      }
    '
```

_(I don't think I converted the context path correctly, but as a rough example...)_

If it's just a style choice and there's no downside to either approach, feel free to ignore this comment!

Or maybe you prefer the JS style to accommodate future expansion of the workflow?
