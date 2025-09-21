From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Sun, 21 Sep 2025 17:17:37 +0000
Message-ID: <402741.c3316132196@nixpkgs.nixlore.dev>
In-Reply-To: <402741@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#issuecomment-3316132196
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not responding to this PR sooner; it slipped passed my attention. Unfortunately I don't think we can ship an ISO with COSMIC.

- We cannot be shipping an entirely new ISO for it. We've specifically taken steps to reduce the amount of space in the binary cache that ISOs take up over the past year. Adding a new ISO would negate a large amount of that. You mentioned creating one of these new ISOs once per release, but this has its own problems.
  - This is not how our infra works, so we would need all new infra code.
  - It is generally not acceptable for us to ship outdated ISOs in the first place.
- We could alternatively add cosmic to the graphical-combined ISO as another specialisation, but this still has problems.
  - That will still increase the size of the graphical-combined ISO, at a time when we're really starved for size budget for them.
  - We support a lot of other DEs. We include Plasma and GNOME in the graphical-combined ISO because those are our two "flagships" so to speak. We can't afford to include them all, so any other needs a very good reason for its inclusion, and I don't see such a reason for COSMIC.
  - COSMIC is only entering beta a few days from now. I don't think that something experimental like that should be one of our favored DEs in the ISO.

Now, there are still some things we can do here. Adding COSMIC to the DE picker in the GUI installer seems reasonable, as long as the experimental status of it is clearly indicated to the user. And having the `installation-cd-graphical-calamares-cosmic.nix` profile in nixpkgs (unused in-tree) for others to import in their own ISO builds seems close enough to zero cost to be something we can do. I just don't think the official infra should be building and distributing such an ISO.
