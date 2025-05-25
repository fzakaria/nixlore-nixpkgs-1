From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 00:22:24 +0000
Message-ID: <385143.r2866573446@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#pullrequestreview-2866573446
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this PR for the first time now.

---

The commit history in this PR needs some work.

- You should rebase your branch on `upstream/master`, not merge it.
- The files are not formatted, neither in the current state (which itself is a blocker), nor in the individual commits. Nixpkgs is 100% formatted now. So should be every one of your commits. Thus, commits called `nixfmt` should be unnecessary.
- Commits called "[review comments](https://github.com/NixOS/nixpkgs/pull/385143/commits/463f7689c6605db63434ac1b338c9d7430275d0c)" should not exist. Such changes should be squashed into the relevant original commit.

---

Perhaps more important than any of my other review comments is this: I do not think this concept should be merged at all. Not in this form nor in any form with my other comments addressed. I'm sorry for the blunt and negative tone. I don't mean to say your contribution is a poor one. I just don't think it's a good fit for NixOS.

This is a serious departure from NixOS's ordinary functioning. The evaluation of a NixOS config is generally considered to be stateless, with the primary exception being the channels managed directly by the user / `nix-channel`. A NixOS config can generally be evaluated and even built on separate machines before being deployed, which cannot work with "desyncs". The near-statelessness of NixOS is one of its key selling points.

I also question the utility of this. The first time a package breaks, you have to rollback your channel, add the desync, and then attempt the upgrade again. In other words, when an unexpected breakage occurs, you still have to perform manual intervention. If the point is that there are packages that break so often that you'd like to have a desync ready for them perpetually, I think that's more of a sign that the package is not well-maintained and shouldn't be in nixpkgs than anything else.

Furthermore, the complexity of this code is high. A once fairly simple module is now quite a bit more complex. We have to weigh the value of this feature against the maintenance cost it incurs upon anyone who works on the `auto-upgrade` mechanism in the future. There is significant cognitive load involved to understand this module with these changes. This is a high cost.

The value we get for that cost? Well, it's hard to say for sure, but this seems very much like a niche need to me. Which makes me wish it lived out of tree rather than in nixpkgs. When something is high in cost and low in impact, we've historically been fairly willing to remove it. This could live out of tree as an alternative implementation of the `auto-upgrade` mechanism.
