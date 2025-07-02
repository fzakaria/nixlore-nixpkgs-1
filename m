From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Wed, 02 Jul 2025 20:12:18 +0000
Message-ID: <421839.rc2180892700@nixpkgs.nixlore.dev>
In-Reply-To: <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2180892700
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -367,46 +367,69 @@ jobs:
> [...]
> +                // https://github.com/octokit/plugin-paginate-rest.js/blob/8e5da25f975d2f31dda6b8b588d71f2c768a8df2/src/iterator.ts#L39-L41
> +                const next = ((allItems.headers.link ?? '').match(/<([^<>]+)>;\s*rel="next"/) ?? [])[1]
> +                if (next) {
> +                  cursor = new URL(next).searchParams.get('after')
> +                  const uploadPath = path.resolve('cursor')
> +                  await writeFile(uploadPath, cursor, 'utf-8')
> +                  // No stats.artifacts++, because this does not allow passing a custom token.
> +                  // Thus, the upload will not happen with the app token, but the default github.token.

Stepping through the code, I _believe_ the [`DefaultArtifactClient`](https://github.com/actions/toolkit/blob/683703c1149439530dcee7b8c5dbbfeec4104368/packages/artifact/src/internal/client.ts#L112C14-L112C35) uses [`getRuntimeToken`](https://github.com/actions/toolkit/blob/683703c1149439530dcee7b8c5dbbfeec4104368/packages/artifact/src/internal/shared/config.ts#L10) which reads the `ACTIONS_RUNTIME_TOKEN` env var. I'm guessing that env var is set by the github-script action, so I'm surprised it _isn't_ using the right token.

But I was following the code using github's web UI, so I may have missed something.
