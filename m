From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_OWNERS:_add_more_standard_environment=E2=80=93r?= =?utf-8?q?elated_libraries?=
Date: Sat, 24 May 2025 15:08:17 +0000
Message-ID: <410455.r2866352002@nixpkgs.nixlore.dev>
In-Reply-To: <410455@nixpkgs.nixlore.dev>
References: <410455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410455#pullrequestreview-2866352002
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice in this file that many of the directories listed in `OWNERS` do not have a trailing slash, yet some do; some directories are globbed, and others are not.

In total, it looks like there are four ways to write OWNERS for a subdirectory:

1. No trailing slash (`/lib/systems`)
2. Trailing slash (`/lib/systems/`)
3. Trailing glob (`/lib/systems/*`)
4. Trailing double glob (`/lib/systems/**`)


Here's where the CI makes that decision:

https://github.com/NixOS/nixpkgs/blob/b5a822b3e49a6c172935fce0243b10a53ccbac87/ci/request-reviews/get-code-owners.sh#L37

And here's the match code, which definitely _looks_ like there's a difference in behavior between the four different ways:

https://raw.githubusercontent.com/hmarr/codeowners/refs/heads/main/match.go

I'm sort of confused about which way to go. Likely I need to stare at the file to see the behavior it produces.
