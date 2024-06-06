From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve Yarn support in Nixpkgs
Date: Thu, 06 Jun 2024 21:41:46 +0000
Message-ID: <317842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317842
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem Statement
The current state of Yarn support in Nixpkgs has been... shoddy at best, including a severe [lack of](https://github.com/NixOS/nixpkgs/issues/95821) [documentation](https://github.com/NixOS/nixpkgs/issues/217252), [lack of lockfile v2 support](https://github.com/NixOS/nixpkgs/issues/254369), [year-old build failures](https://github.com/NixOS/nixpkgs/issues/216061), and (ancient) bugs, including but not limited to #140088, #198312, #184965, #144200, #139227, #284157, most of them have been stale for at least 1–2 years. 

This is exacerbated by the fact that the fundamental architecture of yarn2nix has not been altered much since its inclusion in Nixpkgs 3 years ago, with [literally only *one* commit made in the past 12 months](https://github.com/NixOS/nixpkgs/commit/7d4b7ac4df0e8c277910a1ecb77f3122e8576b30), which would be acceptable if it were not for Yarn's rapid development as of late, especially regarding yarn-berry. 

The current yarn2nix is awfully underequipped to handle codebases that have since migrated to Yarn 4.x, forcing packagers to use prebuilt upstream .deb packages (e.g. [Proton Mail](https://github.com/NixOS/nixpkgs/blob/b8b2a78273ca50b9818a933836370a1a189ced95/pkgs/by-name/pr/protonmail-desktop/package.nix)) or maintain a fork of an older branch (e.g. [Mastodon](https://github.com/NixOS/nixpkgs/issues/277697)), neither of which is at all ideal.

As more and more projects move away from Yarn v1, Nixpkgs needs to be ready to include them, and what we have today simply won't do. What's more worrying, however, is that there also appears to be a **lack of people who are knowledgeable enough in Yarn** to take on the challenge of updating or replacing yarn2nix with something more modern. As I scanned through the issues and PRs created related to Yarn, there seems to be a kind of [aversion](https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-1673738214) or [self-professed lack of knowledge](https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-1712784209) from prominent committers regarding Yarn, and I have to admit to [being in this camp as well](https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-1891948735). 

IMO, this is very problematic, because it indicates that we might just not have people who can tackle Yarn like people who tackled pnpm support in #290715. If that is the case, what should we do with all the Yarn packages we already have in Nixpkgs? They are out there, and we need to be able to build them.

### Proposed Solution

Perhaps we can create a parallel to `pnpm_{8,9}.fetchDeps`, and add an entirely new implementation of yarn2nix that's designed for yarn-berry/Yarn 4.x. Then, we could have packages that use Yarn 1.x use `yarn.mkPackage/fetchDeps` and packages that use Yarn 4.x use `yarn-berry.mkPackage/fetchDeps`. However, the time and energy investment in creating that new implementation should not be underestimated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317842
