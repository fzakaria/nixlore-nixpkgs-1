From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Wed, 02 Jul 2025 20:03:00 +0000
Message-ID: <421839.rc2180875613@nixpkgs.nixlore.dev>
In-Reply-To: <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2180875613
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -367,46 +367,69 @@ jobs:
> [...]
> +                if (next) {
> +                  cursor = new URL(next).searchParams.get('after')
> +                  const uploadPath = path.resolve('cursor')
> +                  await writeFile(uploadPath, cursor, 'utf-8')
> +                  // No stats.artifacts++, because this does not allow passing a custom token.
> +                  // Thus, the upload will not happen with the app token, but the default github.token.
> +                  await artifactClient.uploadArtifact(
> +                    'cursor',

`cursor` is fine as a variable name, however I wonder if the artifact name should be more descriptive?

Perhaps `issue-cursor`, `all-issues-cursor`, `pagination-cursor`, `page-cursor`, `issue-page-cursor`, etc?

That way it might make sense to someone looking at the workflow run's summary page, who would otherwise confused why there is an artifact named "cursor".

Additionally, it would avoid name conflicts if we ever decide we need multiple unrelated cursors. Although that scenario seems unlikely at this point.

_EDIT: this may be irrelevant if we decide to store all the query params from the `next` link_
