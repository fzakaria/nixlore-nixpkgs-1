From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Wed, 15 Nov 2023 14:28:51 +0000
Message-ID: <267084.rc1394280462@nixpkgs.nixlore.dev>
In-Reply-To: <267084.rc1393865240@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.rc1393865240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1394280462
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

Haven't yet: as mentioned in the PR description, IDK of a sensible way to do so, short of creating a dummy org.
That's what I'll do, I just haven't had the time yet.

I had the same thought with regards to security, even though GitHub's docs about permissions read as if it is possible.  In the worst case, it would be possible to give the workflow an explicitly-generated API token with precisely-scoped powers.
