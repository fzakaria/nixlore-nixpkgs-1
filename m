From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Add the step summary as a comment
Date: Mon, 02 Dec 2024 07:01:39 +0000
Message-ID: <360962.rc1865320958@nixpkgs.nixlore.dev>
In-Reply-To: <360962.rc1865303075@nixpkgs.nixlore.dev>
References: <360962@nixpkgs.nixlore.dev> <360962.rc1865303075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360962#discussion_r1865320958
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -267,3 +267,13 @@ jobs:
>            GH_TOKEN: ${{ github.token }}
>            REPOSITORY: ${{ github.repository }}
>            NUMBER: ${{ github.event.number }}
> +
> +      - name: Adding comments

How about `gh pr comment "$NUMBER" --edit-last --body-file comparison/step-summary.md`?

It should post only 1 comment, and update it on every push.
