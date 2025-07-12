From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Sat, 12 Jul 2025 10:40:56 +0000
Message-ID: <424345.c3065048201@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3065048201
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does GitHub let you hang fast-forwards off the merge button? (For only some branches/PRs?)

GitHub has almost no support for fast-forward merges. It doesn't offer any way to do them, and only supports detecting that they have happened.

I.e. if all of a PRs commits show up on its base branch, then the PR is considered merged. But GitHub offers no way to do this using its UI (or its `gh` CLI).

---

That said, if pushes to these branches are fairly infrequent, then using `git push` to merge a fast-forward merge should be fine.

If the branch has been pushed to since it was last fetched, then `git push` will simply error something like "remote branch has diverged".

If that happens, CI could simply error, or it could try again with _another_ fast-forward merge.
