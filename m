From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:18:20 +0000
Message-ID: <417512.rc2152256688@nixpkgs.nixlore.dev>
In-Reply-To: <417512.rc2152236340@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.rc2152236340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152256688
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -101,10 +134,14 @@ jobs:
>                },
>                async (response, done) => (await Promise.allSettled(response.data.map(async (pull_request) => {
>                  try {
> -                  const log = (k,v) => core.info(`PR #${pull_request.number} - ${k}: ${v}`)
> +                  const log = (k,v,skip) => {
> +                    core.info(`PR #${pull_request.number} - ${k}: ${v}` + skip ? ' (skipped)' : '')
> +                    return skip
> +                  }

It's really a bit odd, yeah. I wanted to keep the complexity of this supporting infrastructure low, so I went that way. It's already.. quite a bit of code around the main things done.
