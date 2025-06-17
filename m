From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:09:44 +0000
Message-ID: <417512.rc2152236340@nixpkgs.nixlore.dev>
In-Reply-To: <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152236340
X-GitHub-Login: MattSturgeon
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

Interesting that all uses of `log` make sense to accept a `skip` parameter... Feels like a strange abstraction, but it works here :+1:
