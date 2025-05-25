From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] workflows/eval: drop process job
Date: Sun, 25 May 2025 16:49:03 +0000
Message-ID: <410852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410852
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a bit of rewiring, we can run the diff of attrpaths separately for each system in the outpaths jobs. We then only pass the diff onwards - directly to the `tag` job. The `compare` step then only consists of figuring out the rebuild labels to add and which maintainers to ping. Thus, we can leave out the process job entirely. Some of this was described in https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2883157778.

This gives us:
- One job less, that's always good. Saves 1 min of CI resources per run, just doing setup, nix install and dependency download.
- Slightly faster maintainer pings and ofc faster time to completion for a CI run - that 1 min from above. `nixpkgs-review` doesn't really benefit, the comparison results still come in around the same time.
- The ability to implement very light-weight release-checks on top as discussed in https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2889030491, because each outpaths job already knows about the diff for its system.

I tried to split the commits up to make it reviewable, hopefully that works well.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/410852
base-commit: 199f40f70e47199c03eb962c2b87b41bd22ce945
