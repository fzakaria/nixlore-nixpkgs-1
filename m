From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 19:10:05 +0000
Message-ID: <425449.rc2208442365@nixpkgs.nixlore.dev>
In-Reply-To: <425449.rc2208409426@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.rc2208409426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208442365
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/run b/ci/github-script/run
> @@ -33,18 +35,7 @@ async function run(action, owner, repo, pull_number, dry) {
> [...]
> -        info: console.log,
> -        notice: console.log,
> -        setFailed(msg) {
> -          console.error(msg)
> -          process.exitCode = 1
> -        },
> -      },
> +      core,

Ah, I see this is handled in the next commit. I assume there's no issue with not having all env vars stubbed until then?
