From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Thu, 17 Jul 2025 19:03:35 +0000
Message-ID: <385073.c3085131101@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3085131101
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd argue that old release notes should be purged from master. Each branch should only have the release notes for the current release.

This would defragment things, which may be simpler. But there are other complexities to consider:

---

This would change the workflow for backporting changes that require updating the stable release notes. Previously, it was possible to make changes to the previous release notes on master, and then do a "clean" backport to stable. If we don't have those release notes on master, then the backport PR would additionally need to be the place where release notes are written.

This feels like another place where changes can get missed or forgotten, and adds friction for non-commiters who would not be able to push to an automatically created backport PR; they'd have to manually cherry-pick and create their own backport that additionally updates release notes.

---

The other complexity is in how we build the manuals. They should contain release notes from all versions; effectively a changelog.

If the historic release notes are not in tree, then we would need to find another way to fetch them; either some kind of fixed-output derivation that fetches from all the stable branches, or some kind of impure argument that is overridden when deploying production.

---

These can all be solved. But we should also consider alternatives.

One alternative is periodically syncing the two branches, via CI.

Such a periodic sync would inevitably run into conflicts and occasionally need manual intervention.

We'd also have to decide which branch is canonical, or figure out a way to apply patches from both branches to the other.

---

EDIT: I realise this sounds very negative. That's not my intention. Rather, I'm hoping to highlight potential challenges so we can consider solutions.
