From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Thu, 03 Jul 2025 07:58:51 +0000
Message-ID: <421839.rc2182125385@nixpkgs.nixlore.dev>
In-Reply-To: <421839.rc2180875613@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.rc2180875613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2182125385
X-GitHub-Login: wolfgangwalther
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

I named the artifact `pagination-cursor`.
