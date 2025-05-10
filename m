From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 15:23:37 +0000
Message-ID: <405745.c2868962758@nixpkgs.nixlore.dev>
In-Reply-To: <405745@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#issuecomment-2868962758
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While automation scripts would help, this isn't just a mechanical rewrite - it's a build system replacement that often requires manual intervention. Many packages have implicit issues that surface during migration. Ignoring dependency checks might simplify the work in some cases, but that merely postpones the underlying problems.
> I previously created a simple migration script, but ended up with hundreds of unverified commits in my local repository that I couldn't validate for build.

When I deprecated `substituteAll`, I created some refactor tools for myself to do it at https://github.com/technowledgy/refactor-tractor. I basically did two things:
- Used ast-grep to replace substituteAll with replaceVars.
- Triggered a simplified build of the result for quick verification.

This worked very well, ultimately. I was able to deal with the biggest number of packages that way, and then had a few remaining that needed manually work.

This will probably be more complicated than that, but maybe we can start with something that tries to find leaf packages, which don't cause other rebuilds, do some automated migration, and then verify via nixpkgs-review? Would it be enough to make the packages build - or would they need to be verified manually as well?
