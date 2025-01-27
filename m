From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Mon, 27 Jan 2025 20:21:41 +0000
Message-ID: <365218.c2616809533@nixpkgs.nixlore.dev>
In-Reply-To: <365218@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#issuecomment-2616809533
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what @SigmaSquadron was suggesting is that you pull all the pieces into individual derivations as /pkgs/by-name/ar/archtika/{package,service,api,webapp}.nix then import them into package.nix with `let web-app = callPackage ./webapp.nix {}`. (You can override or add parameters to the call as needed.)

As you approach the finish line, there's some git cleanup to do:
1. Merging `master` pulled in some extraneous information (did you mean to add two names to maintainers?). So let me walk you through the nixpkgs way (from [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)):
```sh
git checkout archtika-pkg
# Back out the merge
git reset --hard HEAD~1
# Rebase onto master, nixpkgs-style
git checkout master
git fetch upstream master
git checkout archtika-pkg
git rebase master
# Fix any merge conflicts before pushing
git push --force-with-lease
```
2. The maintainers list update should only contain your entry. I think you picked up someone else's in merging `master`. Step 1 should have fixed that.
