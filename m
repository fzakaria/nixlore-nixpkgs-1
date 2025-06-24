From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:20:28 +0000
Message-ID: <419481.rc2163694218@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163694218
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -280,18 +290,20 @@ jobs:
> [...]
> -                (response, done) => response.data.map(pull_request => handlePullRequest(pull_request, done, cutoff))
> +                  q: [
> +                    `repo:"${process.env.GITHUB_REPOSITORY}"`,
> +                    'type:pr',
> +                    'is:open',
> +                    `updated:>=${cutoff.toISOString()}`
> +                  ].join(' AND '),
> +                  advanced_search: true

Should we add a comment that `advanced_search` will be removed (and become the default/only behaviour) in September?
