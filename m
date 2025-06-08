From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: cancel concurrent runs
Date: Sun, 08 Jun 2025 13:45:21 +0000
Message-ID: <414800.c2954087993@nixpkgs.nixlore.dev>
In-Reply-To: <414800@nixpkgs.nixlore.dev>
References: <414800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414800#issuecomment-2954087993
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually thinking about this after running into the same issue with the workflow in Nixvim.

> With a concurrency group and cancelling in-progress jobs, only one of those jobs will remain.

I may be wrong, but I believe cancelled jobs still (kinda) count as a failure, at least enough to trigger an email notification?

There may also be the potential for race conditions here; as it's the _already running_ job that gets cancelled. E.g. maybe the job could get cancelled after pushing the backport branch but before creating the PR? Or at least, after doing some backporting work but before finishing. Not sure if these are practical or theoretical issues though.

Maybe there's a way to use a non-cancelling concurrency group, but have the subsequent jobs "skip" if the backport has already happened?

Or maybe I'm just over-thinking this?
