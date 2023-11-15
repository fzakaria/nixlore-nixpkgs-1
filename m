From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Wed, 15 Nov 2023 14:39:49 +0000
Message-ID: <267084.rc1394298803@nixpkgs.nixlore.dev>
In-Reply-To: <267084.rc1393865240@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.rc1393865240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1394298803
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reinvite-maintainers.yml b/.github/workflows/reinvite-maintainers.yml
> @@ -0,0 +1,57 @@
> [...]
> +        uses: actions/github-script@v6
> +        with:
> +          script: |
> +            github.rest.teams.addOrUpdateMembershipForUserInOrg({
> +              context.repo.owner,
> +              'nixpkgs-maintainers',
> +              context.payload.comment.user.login,
> +            });

PS: Looks like some of the docs were (as expected) misleading; the page about making API calls as a GitHub app within a repo clearly states:
>  should use the built-in `GITHUB_TOKEN` if possible. However, the `GITHUB_TOKEN` can only access resources within the workflow's repository

That's fine, creating an org-scoped token was the workaround I had in mind anyhow.
