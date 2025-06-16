From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflow/labels: fix scheduled runs
Date: Mon, 16 Jun 2025 14:34:23 +0000
Message-ID: <417250.rc2150169499@nixpkgs.nixlore.dev>
In-Reply-To: <417250.patch.97130d08e19e@nixpkgs.nixlore.dev>
References: <417250@nixpkgs.nixlore.dev> <417250.patch.97130d08e19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417250#discussion_r2150169499
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -98,96 +99,105 @@ jobs:
> [...]
> +
> +                  await artifactClient.downloadArtifact(artifact.id, {
> +                    findBy: {
> +                      repositoryName: context.repo.repo,
> +                      repositoryOwner: context.repo.owner,
> +                      token: core.getInput('github-token')
> +                    },
> +                    path: path.resolve(pull_request.number.toString()),

:+1:
