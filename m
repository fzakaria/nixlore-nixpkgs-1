From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/request-reviews: request codeowners from parent folders
Date: Sat, 24 May 2025 15:22:53 +0000
Message-ID: <373527.c2906889871@nixpkgs.nixlore.dev>
In-Reply-To: <373527@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527#issuecomment-2906889871
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather fork-and-update the `codeowners` tool to implement this feature, rather than this Bash business. It looks like it would fit under a `--closure` or `--all-owners` flag maybe.

https://raw.githubusercontent.com/hmarr/codeowners/refs/heads/main/match.go is the relevant code.

As I posted in https://github.com/NixOS/nixpkgs/pull/410455, it looks like there are four possible selectors for a directory:

1. No trailing slash (`/dir/a`)
2. Trailing slash (`/dir/a/`)
3. Trailing glob (`/dir/a/*`)
4. Trailing double glob (`/dir/a/**`)

... to say nothing of prefixed trailing glob, like this: `/dir/a**`)

My initial testing shows that none of these actually change this behavior, though. It appears that the logic tries to find the row that most closely matches the file.
