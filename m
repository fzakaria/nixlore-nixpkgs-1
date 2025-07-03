From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Thu, 03 Jul 2025 07:40:51 +0000
Message-ID: <421839.rc2182089652@nixpkgs.nixlore.dev>
In-Reply-To: <421839.rc2180892700@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.rc2180892700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2182089652
X-GitHub-Login: wolfgangwalther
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

> I'm guessing that env var is set by the github-script action, so I'm surprised it _isn't_ using the right token.

I don't think that's the case. This `ACTIONS_RUNTIME_TOKEN` variable seems to be an undocumented, internal variable from GitHub Actions and is only set by the runner - to the same token as `github.token`. So it's really stupid that `DefaultArtifactClient` uses that without a way to override it on the class instance level. It only supports passing a new token in the `findBy` arguments for some of the calls, but not upload...
