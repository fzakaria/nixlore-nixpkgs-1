From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHAs sometimes fail to fetch the repo
Date: Sat, 30 Nov 2024 00:57:59 +0000
Message-ID: <360271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360271
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've regularly observed PRs where a bunch of GHA checks fail with:

```
Fetching the repository
  /usr/bin/git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=1 origin +refs/pull/356919/merge:refs/remotes/pull/356919/merge
  Error: fatal: couldn't find remote ref refs/pull/356919/merge
  The process '/usr/bin/git' failed with exit code 128
```

Fetching the PR should basically never fail unless GH is having a moment and in that case we shouldn't error out but rather retry (ideally using exponential back-off).

Our current fetch step actually does retry but it only attempts twice it and only waits like 12+-2 seconds each time it seems.

Timely CI completion is a lot less critical than not sending the PR author a bunch of confusing CI failure notifications IMHO, so we should retry for a lot longer that that.  
I think a timeout of 30min would be appropriate because, after that long, an error that is more critical than a temporary hiccup is likely to have occured and it's okay to fail loudly. It's also not an unreasonable amount of time in Nixpkgs PR lifecycle time scales IMHO; you wouldn't expect anything noteworthy to have happened 30min after opening a PR. (You would expect the basic checks to have completed under normal circumstances of course but actually interesting interactions (ofBorg, reviews) are likely to take *much* longer.)

cc @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360271
