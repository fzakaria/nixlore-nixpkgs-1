From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Mon, 09 Jun 2025 13:53:11 +0000
Message-ID: <415259.r2909762722@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#pullrequestreview-2909762722
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the status-quo, automated (?) by @wegank, is different though. 

I believe the current automation has been inconsistent with whether or not it counts stale reviews.

I don't think we need to get too hung up on maintaining the _exact_ status quo of an unofficial labeling bot :slightly_smiling_face: 

> I assume we'll want that behavior and we should implement it as a **branch protection rule**

Note there are actually two very similar protection/ruleset rules:

- > **Dismiss stale pull request approvals when new commits are pushed**
  > New, reviewable commits pushed will dismiss previous pull request review approvals.
- > **Require approval of the most recent reviewable push**
  > Whether the most recent reviewable push must be approved by someone other than the person who pushed it.

These are related but subtly different; one relates to whether "old" approvals still count, the other relates to "who" can sign off the latest code.

---


Personally, I find the label more useful when it includes all approvals, even if they didn't approve the very latest code.

I'd be in favour of this PR counting all approvals; outdated or not, and by committers or not. IIUC that is how the PR behaves currently?

I think follow-up PRs/issues could discuss whether we want to add another label for "up-to-date approvals" and/or formalise what exactly counts as an "approval" for the existing label. Whether and what branch protection/rulesets we want should also be a separate discussion.

> How is `12.approved-by: package-maintainer` to be defined? [...] I went with "at least one reviewer needs to maintain at least one of the touched packages" to add this label.

SGTM
