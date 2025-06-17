From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 09:01:15 +0000
Message-ID: <417463.rc2151728976@nixpkgs.nixlore.dev>
In-Reply-To: <417463.rc2151644080@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev> <417463.rc2151644080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#discussion_r2151728976
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -105,6 +105,7 @@ jobs:
> 
>                    log('Last updated at', pull_request.updated_at)
>                    if (new Date(pull_request.updated_at) < cutoff) return done()
> +                  log('URL', pull_request.html_url)

Makes me wonder if the "updated at" log should also print whether the PR is going to be skipped or acted upon.

E.g.
```js
const previouslyLabelled = new Date(pull_request.updated_at) < cutoff
log(
  'Last updated at',
  pull_request.updated_at + (previouslyLabelled ? " (skipping)" : "")
)
if (previouslyLabelled) return done()
```
> The problem is that the `core` logging functions always print to stdout/stderr immediately, so all those logs _will_ be interleaved

I actually started typing out a suggestion based on `try {} finally {}`, then deleted it because I figured you already had a solution...
```js
const logs = []
const log = (k, v) => logs.push(`PR #${pull_request.number} - ${k}: ${v}`)
try {
  // existing code
} finally {
  logs.forEach(core.info)
}
```
