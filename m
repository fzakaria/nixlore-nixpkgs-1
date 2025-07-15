From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 17:18:47 +0000
Message-ID: <425449.rc2208100204@nixpkgs.nixlore.dev>
In-Reply-To: <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208100204
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -0,0 +1,188 @@
> [...]
> +
> +      if (diff) {
> +        // Limit the output to 10k bytes and remove the last, potentially incomplete line, because GitHub
> +        // comments are limited in length. The value of 10k is arbitrary with the assumption, that after
> +        // the range-diff becomes a certain size, a reviewer is better off reviewing the regular diff in
> +        // GitHub's UI anyway, thus treating the commit as "new" and not cherry-picked.
> +        // Note: This could still lead to a too lengthy comment with multiple commits touching the limit. We
> +        // consider this too unlikely to happen, to deal with explicitly.

```suggestion
        // Note: if multiple commits are close to the limit, this approach could still lead to a comment that's too long.
        // We think this is unlikely to happen, and so don't deal with it explicitly.
```
