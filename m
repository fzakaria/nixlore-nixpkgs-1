From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Tue, 22 Apr 2025 21:11:53 +0000
Message-ID: <400934.rc2054882053@nixpkgs.nixlore.dev>
In-Reply-To: <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.patch.90a5b883645b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2054882053
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
>  ## Commit conventions
>  [commit-conventions]: #commit-conventions
>  
> -- Create a commit for each logical unit.
> +- A commit should _only_ be split into more commits if it's not independent and understandable by itself.

I would expect the conventions to rather describe the desired state. I find it a bit weird to talk about splitting and combining commits when it would make more sense IMO to create adequately scoped commits from the start. Though it would make sense to have that in reviewer guidelines (or perhaps a detailed notes to conventions).

Additionally, it was not immediately obvious to me that the negation is meant to apply to the whole the conjunction.

Maybe something like:

```suggestion
- Each independent change should result in a separate commit, unless it is not understandable by itself.
```

Though I would say, being understandable by itself entails being independent (and, contraposed, not being independent entails not being understandable by itself) so perhaps the second clause is redundant. But that takes us right back to the start:

```suggestion
- Each independent change should result in a separate commit.
```
