From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 18:41:39 +0000
Message-ID: <311069.c2106340377@nixpkgs.nixlore.dev>
In-Reply-To: <311069@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#issuecomment-2106340377
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea to just open a PR. I like your idea, but it needs a bit of work.

I didn't bother with a warning, but if we're going to warn, we should be careful not to cause warning fatigue.
Let's consider the possible combinations:

- `versionCheck == true`:
  - **ok**: report ok
  - **mismatch**: report error
- `versionCheck == false`:
  - Caller has decided that they don't want it.
  - **mismatch**: Don't cause warning fatigue. Don't report anything.
  - **ok**: It may *seem* better to report, but probably the caller has a good reason to disable the check; maybe the version is unreliable instead of always incorrect
- unset:
  - **ok**: Caller should set it to true. Tell them to enable the check?
  - **mismatch**: Caller should provide the expected version or disable the check, and we can tell in a message.

What do you think?
