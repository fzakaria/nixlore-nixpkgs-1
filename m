From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflow/labels: fix scheduled runs
Date: Mon, 16 Jun 2025 14:35:52 +0000
Message-ID: <417250.rc2150172587@nixpkgs.nixlore.dev>
In-Reply-To: <417250.patch.97130d08e19e@nixpkgs.nixlore.dev>
References: <417250@nixpkgs.nixlore.dev> <417250.patch.97130d08e19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417250#discussion_r2150172587
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -98,96 +99,105 @@ jobs:
> [...]
> +                  throw new Error(`Labeling PR #${pull_request.number} failed.`, { cause })
>                  }
> -              }))
> +              })))
> +              .filter(({ status }) => status == 'rejected')
> +              .map(({ reason }) => {
> +                core.setFailed(reason)
> +                core.error(reason.cause)

:exploding_head:
