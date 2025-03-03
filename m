From: "mikitsu" <mikitsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: don't allocate coinciding subuid ranges with autoSubUidGidRange
Date: Mon, 03 Mar 2025 11:56:45 +0000
Message-ID: <386501.c2694130261@nixpkgs.nixlore.dev>
In-Reply-To: <386501@nixpkgs.nixlore.dev>
References: <386501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386501#issuecomment-2694130261
X-GitHub-Login: mikitsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For systems which currently have coinciding subuid ranges,  the current code will silently assign new ranges. There are two ways I can think of to handle this:

1. still assign new ranges, but add a warning when we detect that a subuid range has changed. This warning can include a copy-pastable config snippet to explicitly set the range for the user to the old value, making it opt-in but easy to keep the current ranges. This would require minimal code changes (just the warning).
2. keep the old ranges, and add a warning that some ranges coincide. To get non-coinciding ranges, users will need to manually edit `/var/lib/nixos/auto-subuid-map`. This requires more extensive code changes.

I'd prefer the first option, since
- I expect relatively few people to be affected: you'd have to have existing coinciding ranges (which implies at least three mot likely human users with `autoSubUidGidRange = true`) and use podman or other software that makes use of subuids
-  if you're affected, you'll probably want to not have coinciding ranges anyway (unless your users all trust each other)
- choosing the non-default is easy

However, if not breaking existing systems under any circumstances is important, I'd be happy to implement the second one.
