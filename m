From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should options mentioned in old release notes have to be up to date?
Date: Fri, 18 Jul 2025 09:24:50 +0000
Message-ID: <385073.c3088771818@nixpkgs.nixlore.dev>
In-Reply-To: <385073@nixpkgs.nixlore.dev>
References: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073#issuecomment-3088771818
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This folder is not version specific. Thus, when you create a new file it counts for 25.11 on master - but the same file, when it is backported in the same location counts for 25.05 on the stable branch. 

> Technically "backporting a release note item" should always *remove* the item from the unstable release notes, too. That's because the release notes are a changelog between major versions. And if feature X is added in 25.05, then it should *not* show up in 25.11 anymore - even if the addition to both came in the 25.11 cycle.

Exactly; that's what I was hinting at.

In your earlier wording it sounded like you were implying someone could add/edit an unstable release note and then backport that entry to stable; however that'd result in an incorrectly duplicated release notes entry.

So even with the new proposal, care still needs to be taken to **not** add an unstable release note if planning to backort, or to **remove** the unstable release note if a backport is done retrospectively.

---

As you say, this is no different to the current workflow. The only difference being not having a copy of the stable release notes on the master branch means that you can't "plan ahead" and directly edit the stable release note on a PR that you know will be backported.

This situational convenience _is_ part of the "bug" you describe, so it is reasonable to sacrifice it if we end up with a better solution overall. But we should keep common workflow patterns in mind when planning a new system.

---

As an example, during the 25.05 cycle there was a release note for nexusmods-app. Each time the package was bumped, we updated the release note entry. After 25.05 was released, package bumps continued to edit the 25.05 rl-entry, because those update PRs are already marked with the backport label and we know they will be backported.

With the new proposal, this would not be possible with a single cherry-pickable patch; instead we'd need a package bump on master, then we'd need to separately edit the release note when creating the backport.

---

As another example, let's say some new changes worthy of a release note is added to master with no initial plans to backport. An unstable rl-entry is added. Then it is later decided to backport the change.

Currently, we would need two PRs: one PR to master moves the rl-entry from unstable to stable, then another PR backports the change and its release note.

With the new proposal that'd still be two PRs, but done in a different order: One PR backports the change and its rl-entry, then another PR removes the release note from master.

---

Let's also consider what happens if there are stable and unstable release notes for two separate but related changes. If the unstable change is backported, let's imagine that the release notes should be combined into a single, reworded, stable rl-entry.

In this scenario, we would currently create two PRs: one removes the unstable release note and rewords the stable release note, then another PR backports the unstable change and the reworded stable rl-entry.

With the new proposal, we would need one PR to remove the unstable release note, then when backporting we would need to remember to reword the stable release note.

---

Because loose files won't conflict, it is also more likely that we'd accidentally backport an unstable rl-entry, forgetting to remove it on master or forgetting to include the removal in the backport PR. That said, there are plenty of other footguns that apply to the current system, so this isn't necessarily a worse situation.
