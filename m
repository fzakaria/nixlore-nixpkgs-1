From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_update_cursor_to_0.44.11,_add_multi-platform_su?= =?utf-8?q?pport,_modify_update_s=E2=80=A6?=
Date: Sun, 05 Jan 2025 19:28:56 +0000
Message-ID: <371208.c2571727489@nixpkgs.nixlore.dev>
In-Reply-To: <371208@nixpkgs.nixlore.dev>
References: <371208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371208#issuecomment-2571727489
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will need help with this. I do not fully understand git version control. I do not have pull-request experience.

No worries, I've got your back. Thank you for stepping out and doing this!

## Git, (over-)simplified

Git is basically a system where you can make a copy of a group of files and sync your copy to pick up changes in its parent. You can also send changes to the parent by creating a "pull request" that says "I would like to add my files to yours". (Apologies if this is over-simplified! I'm assuming minimal knowledge to start.)

Git uses "branches" to manage individual streams of work. Nixpkgs' `master` branch holds the latest versions of everything and picks up hundreds of new changes a day. 

## You may want to work in a branch

Right now, you're sending me a pull request from your `master` branch. The catch is, if you ever sync in changes from nixpkgs (`git pull` or the **Sync Fork** button in Github), you're going to wind up with hundreds of unrelated changes added to your PR. 

You might want to move your work onto a new branch then open a new PR on that new branch. That will make your life easier when you need to make any changes. Once this gets approved, it'll be merged into master.

## How to move to a new branch

1. Make a copy of your `pkgs/by-name/co/code-cursor/package.nix` and stash it somewhere such as on your desktop.
2. Back out your change from `master`: `git reset --hard HEAD~1` tells git to forget the latest change
3. Pull in all the latest changes from nixpkgs:master: `git fetch upstream`
4. Now create a branch and start using it: `git switch --create cursor-add-platforms upstream/master`
5. This will put you in a branch that looks like `master` but which isolates your changes to the branch (and lets master update independently of your branch)
6. Now copy your modified package.nix into place.
7. Create your new PR (if you're using VSCode, the "GitHub Pull Requests" extension helps a lot) and select the platforms you've tested yourself (linux, mac). It's ok to not test everything if you can't; we can get other reviewers to help with that.

If you do this, include the line `Supercedes #371208` in your PR description so anyone who looks here knows to look at your new PR instead.

If you don't want to do this, we can continue with your master branch, but you'll have to be careful about pulling changes.

## See also

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests
