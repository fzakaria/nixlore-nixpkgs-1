From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 21:36:04 +0000
Message-ID: <377334.r2859183398@nixpkgs.nixlore.dev>
In-Reply-To: <377334@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#pullrequestreview-2859183398
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

i'll bite the bait

that screenshotted commit with the short writeup - https://github.com/nixos/nixpkgs/commit/c2ef848936cd85bce7c2a4ba2e4707388bed89b1 - was made after your original commit with my diffs (https://github.com/NixOS/nixpkgs/commit/8465fe6ea5da6e7cc27089aed3a3a74bd92b18a0), which appears to be a line-by-line copy of my below two commits from yesterday

https://github.com/NixOS/nixpkgs/commit/042acb070b81d32f388f6109d1a4139b61c6924a
https://github.com/NixOS/nixpkgs/commit/a4a318f1ad5d3cfb860b6c2c36741d03d088d59b

Lines in question that is quite obvious:

https://github.com/NixOS/nixpkgs/commit/8465fe6ea5da6e7cc27089aed3a3a74bd92b18a0#diff-62f7294149d81149b2724158561ac4a54a57ab507239fe806de590326191c1b5R39-R74 (comment on line 74)

https://github.com/NixOS/nixpkgs/commit/8465fe6ea5da6e7cc27089aed3a3a74bd92b18a0#diff-62f7294149d81149b2724158561ac4a54a57ab507239fe806de590326191c1b5R62 (the mv line on line 62)

https://github.com/NixOS/nixpkgs/commit/8465fe6ea5da6e7cc27089aed3a3a74bd92b18a0#diff-62f7294149d81149b2724158561ac4a54a57ab507239fe806de590326191c1b5R34 (the sed line on line 34)

sure the sed line is arguable but the `Update:` comment? c'mon..

---

unrelated to above, could you update the commit msg to have below so the reasons for the change is in the git log tree.
```
* Broken symlinks: nixpkgs build now checks for broken symlinks, this PR
adds all the relevant directories back to the out dir so all symlinks are
intact.
* Missing npm: wrangler specifies an older version of pnpm than the one in
pnpm_9 as used in the build process, this PR patches the package.json to remove
the pnpm version so pnpm_9 doesn't attempt to change it's version resulting in a
pnpm binary not found error.
```
and if you want to actually credit me, append below that bit. (i don't care that much about the commit credits, but at least acknowledge you blatantly copied it. not inspired...
```
Co-authored-by: Ezri Zhu <me@ezrizhu.com>
```
---

im unsubbing from this thread, this has done nothing but to detract from my day. I am very new to nixpkgs but if the culture is always like this then I don't see a point in me trying to learn to contribute to this repo any further.

EDIT:
I have no qualms with you going ahead with your PR, but I do ask that you're at least receptive of my feedback and add the other part of my commit that you at least saw, which is the explanation in the commit message. I think the explanation being in the tree adheres to the commit conventions better and saves future maintainers the hassle of digging up this thread that is very long.

PS: I go by she/her. Please don't refer to me like that again.
