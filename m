From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] git: 2.44.1 -> 2.45.1
Date: Fri, 17 May 2024 14:01:37 +0000
Message-ID: <312211.r2063523851@nixpkgs.nixlore.dev>
In-Reply-To: <312211@nixpkgs.nixlore.dev>
References: <312211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312211#pullrequestreview-2063523851
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## Notes for the “git: 2.44.1 -> 2.45.1” commit

I was able to build and run these packages on NixOS 23.11 (x86-64):

- `git`
- `gitMinimal`
- `gitSVN`
- `gitFull`

I tried cloning a repo with each of them, and they all worked. For this commit, I only have one small suggestion. You wrote the commit message like this:

```
git: 2.44.1 -> 2.45.1
Fixes  CVE-2024-32002, CVE-2024-32004, CVE-2024-32020,
CVE-2024-32021 and CVE-2024-32465
https://github.com/git/git/blob/v2.45.1/Documentation/RelNotes/2.45.1.txt
```

I would add a blank line in between the subject and the body of the commit:

```
git: 2.44.1 -> 2.45.1

Fixes  CVE-2024-32002, CVE-2024-32004, CVE-2024-32020,
CVE-2024-32021 and CVE-2024-32465
https://github.com/git/git/blob/v2.45.1/Documentation/RelNotes/2.45.1.txt
```

## Notes for the “git: add passthru.update script” commit

The update script gives errors if `git` isn’t already up to date:

```console
$ git switch update-git 
Switched to branch 'update-git'
Your branch is up to date with 'pr-JohnRTitor/update-git'.
$ git revert de05a8c1cf94dc7f5eee0074ca91cb0e1d2481cd
Auto-merging pkgs/applications/version-management/git/default.nix
[update-git c18a58b71366] Revert "git: 2.44.1 -> 2.45.1"
 1 file changed, 2 insertions(+), 2 deletions(-)
$ nix-shell maintainers/scripts/update.nix --argstr package git

Going to be running update for following packages:
 - git-2.44.1

Press Enter key to continue...

Running update for:
 - git-2.44.1: UPDATING ...
 - git-2.44.1: ERROR

--- SHOWING ERROR LOG FOR git-2.44.1 ----------------------

grep: warning: stray \ before {
warning: could not open directory 'pkgs/applications/version-management/git-and-tools/git/': No such file or directory
fatal: pathspec '/home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/repo/pkgs/applications/version-management/git-and-tools/git/default.nix' did not match any files


--- SHOWING ERROR LOG FOR git-2.44.1 ----------------------
The update script for git-2.44.1 failed with exit code 128
$ 
```

Despite the errors, it does successfully update `git`.
