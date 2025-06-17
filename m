From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:08:04 +0000
Message-ID: <417512.rc2152232837@nixpkgs.nixlore.dev>
In-Reply-To: <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152232837
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -200,6 +238,9 @@ jobs:
>                .map(({ reason }) => core.setFailed(`${reason.message}\n${reason.cause.stack}`))
>              )
>  
> +            // API requests are approximate, because the artifactClient makes some as well.
> +            core.notice(`Processed ${stats.prs} PRs and made up to ${stats.requests + stats.prs * 3} API requests.`)

Based on the above comment:

```suggestion
            core.notice(`Processed ${stats.prs} PRs and made ~${stats.requests + stats.prs * 3} API requests.`)
```

```suggestion
            core.notice(`Processed ${stats.prs} PRs and made approximately ${stats.requests + stats.prs * 3} API requests.`)
```

```suggestion
            core.notice(`Processed ${stats.prs} PRs and made roughly ${stats.requests + stats.prs * 3} API requests.`)
```
