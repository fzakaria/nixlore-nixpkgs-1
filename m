From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sat, 14 Jun 2025 21:50:20 +0000
Message-ID: <416808.rc2147350896@nixpkgs.nixlore.dev>
In-Reply-To: <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147350896
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -31,57 +35,107 @@ jobs:
> [...]
> -            } else {
> -              pull_requests = [ context.payload.pull_request ]
> +            const artifactClient = new DefaultArtifactClient()
> +
> +            const cutoff = new Date(await (async () => {
> +              // Always run for Pull Request triggers, no cutoff since there will be a single
> +              // response only anyway.
> +              if (context.payload.pull_request?.number) return 0

`new Date(0)` is `Wed Dec 31 1969 16:00:00 GMT-0800 (Pacific Standard Time)` aka [the UNIX epoch](https://en.wikipedia.org/wiki/Unix_time).
