From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 18:59:57 +0000
Message-ID: <425449.rc2208409426@nixpkgs.nixlore.dev>
In-Reply-To: <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208409426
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

Q: does this expect us to have stubbed any env? E.g. `GITHUB_ENV`, `GITHUB_OUTPUT`, `GITHUB_STEP_SUMMARY`, files.
