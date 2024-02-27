From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thoughts on `isInOldestRelease`
Date: Tue, 27 Feb 2024 23:22:34 +0000
Message-ID: <291939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291939
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `isInOldestRelease` function is super confusing, but I'm pretty sure it's meant to be used when you introduce a new feature (`substitutions` here) to deprecate a feature (`replacements` here).

So the "is in oldest release" terminology refers to the new feature being in the oldest supported release.

If the warning was unconditional, the problem is that third-party projects that aim to support all stable NixOS releases will struggle during the 1 month period in which there's two stable releases, because:
- The new feature isn't usable because the previous release didn't support it
- The old feature would always give a warning and users would complain about this

So the third-party project could either:
- Ignore the user complaints about the warning until the previous release isn't supported anymore anyways
- Implement some logic to use the new feature conditionally on the new release. But this seems barely worth it for that 1 month period.

By using `isInOldestRelease` here, there's no warning for the old feature during the 1 month period where both releases are stable. Therefore no users will be upset.

Though this does push the problem around a bit, because as soon as the previous release isn't supported anymore, the warning will start appearing. So in order to actually avoid warnings for users, the third-party project has to synchronise releases to NixOS, which doesn't seem ideal.

It might be better to have a version of `isInOldestRelease` that is delayed by one more release, such that third-party projects have an entire release cycle to start using the new feature.

_Originally posted by @infinisil in https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1505134740_

Ping @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291939
