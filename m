From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 18:35:11 +0000
Message-ID: <412068.rc2116427069@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2116329928@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2116329928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116427069
X-GitHub-Login: wolfgangwalther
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

It's the other way around: I would like to move much of the bash code we currently have in actions to Javascript based actions. That's because there is a real concern of code injection when using `${{ ... }}` syntax in bash code with user provided input accidentally. Thus, we use the `env:` pattern, where those are pre-defined as environment variables... but that's easily forgotten.

By running more stuff in Javascript actions, those things tend to be easier - because the `context` is natively available, so we don't need all those interpolations.

For now, I am focused on those sections which make API requests, I think those are easier to do in general in Javascript, too. *Especially*, when dealing with results, which is really annoying with all the `jq` magic in bash.

In terms of non-api-request-making code, I'm keeping this in bash right now, but I'm trying to really reduce it to very simple commands. Recently, I have moved all the more complex calls to the various tools inside `ci/`, so we can call all of that locally via `nix-build ci -A xxx`. This removes much of the variance, but also gives us a much better DX.

My bigger goal here is, and you might notice the pattern there, that I'd like to cleanly split "CI" from "Github Actions". I'd like to make as much as possible of that forge-agnostic and live inside `ci/`. `ci/` should be independent of GHA eventually. And then the `.github/workflows` would contain the Github Actions specific stuff... which boils down mostly to the workflow definitions and.. API calls. And now we're full circle ;)
