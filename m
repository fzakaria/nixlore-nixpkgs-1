From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sat, 14 Jun 2025 21:57:25 +0000
Message-ID: <416808.rc2147355086@nixpkgs.nixlore.dev>
In-Reply-To: <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147355086
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -31,57 +35,107 @@ jobs:
> [...]
> +                  run_id,
> +                  name: 'comparison'
> +                })).data.artifacts[0]
> +
> +                // Instead of checking the boolean artifact.expired, we will give us a minute to
> +                // actually download the artifact in the next step and avoid that race condition.
> +                log('Artifact expires at', artifact.expires_at)
> +                if (new Date(artifact.expires_at) < new Date().getTime() + 60 * 1000) return;

Isn't this a type error?
```suggestion
                if (new Date(artifact.expires_at) < new Date(new Date().getTime() + 60 * 1000)) return;
```
