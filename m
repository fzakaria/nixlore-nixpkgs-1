From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Mon, 02 Jun 2025 14:57:39 +0000
Message-ID: <412068.rc2121414030@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2121397729@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2121397729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2121414030
X-GitHub-Login: MattSturgeon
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

Might need `contents: write` instead of `pull-requests: write` for minimising a comment?

Normally only committers can hide someone else's comment, anyone can usually hide their own.

Maybe because its a bot-written comment, GitHub doesn't realise its their own comment?
