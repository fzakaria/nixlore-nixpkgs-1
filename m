From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 14:49:26 +0000
Message-ID: <405745.c2868941686@nixpkgs.nixlore.dev>
In-Reply-To: <405745@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#issuecomment-2868941686
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we need a deprecation notice targeted at nixpkgs developers rather than warnings for nix users. This is essentially about creating a mechanism to more actively address the `"3.skill: sprintable"` issue.

Currently, over 2k packages use `format = "setuptools"`, and despite two or three years of migration efforts by our Python team and package maintainers, it's unrealistic for us to handle all these migrations alone.

While automation scripts would help, this isn't just a mechanical rewrite - it's a build system replacement that often requires manual intervention. Many packages have implicit issues that surface during migration. Ignoring dependency checks might simplify the work in some cases, but that merely postpones the underlying problems.
I previously created a simple migration script, but ended up with hundreds of unverified commits in my local repository that I couldn't validate for build.

The ideal solution would be implementing a system that alerts developers about the deprecation and encourages them to run migration scripts for packages.
