From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Reapply "build(deps): bump cachix/install-nix-action from 30 to 31"
Date: Wed, 19 Mar 2025 18:18:03 +0000
Message-ID: <391347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391347
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was reverted in #390695, more discussion over there.

I was not able to reproduce the problem locally, but easily in my own fork by re-applying the commit:
https://github.com/wolfgangwalther/nixpkgs/actions/runs/13953151439/job/39057945183

I then applied the fix as suggested by @Mic92 in https://github.com/NixOS/nixpkgs/pull/390695#issuecomment-2729959688. This fixed it.

I also double-checked, the other uses of `builtins.fromJSON` (as well as `builtins.readFile`) in the ci-code are not going to deal with store paths, this is the only case.

Thus, it should be safe to re-apply this again.

## Things done

- [x] Tested in my fork
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391347
base-commit: 19616152bfa69ebadc34d12c5b59b2f18c55844b
