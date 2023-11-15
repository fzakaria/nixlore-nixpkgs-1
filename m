From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Wed, 15 Nov 2023 08:57:20 +0000
Message-ID: <267084.rc1393865240@nixpkgs.nixlore.dev>
In-Reply-To: <267084.r1731531547@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.r1731531547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1393865240
X-GitHub-Login: zimbatm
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

Did you test this? It would be a pretty big security issue if GitHub Actions could change settings on the org level.
